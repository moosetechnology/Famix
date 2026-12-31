"
I test that a generator removes the methods it does not produce anymore from the entities of its submetamodels.

`FamixRemoteRemovalsTestGeneratorB` is the generator under test. Most of my tests generate several versions of its metamodel, one after the other, then compare the methods of the image with those that the last version alone gives.
"
Class {
	#name : 'FmxMBGeneratorRemoteRemovalsTest',
	#superclass : 'TestCase',
	#category : 'Famix-MetamodelBuilder-Tests-Tests',
	#package : 'Famix-MetamodelBuilder-Tests',
	#tag : 'Tests'
}

{ #category : 'helpers' }
FmxMBGeneratorRemoteRemovalsTest >> assertEvolutionLikeNewGeneration: definitions [
	"Each definition is a version of the metamodel. After the generation of each one, the methods must be those that this version gives in an image that never had another one."

	| expectedMethods |
	expectedMethods := definitions collect: [ :definition |
			                   self resetMetamodels.
			                   FamixRemoteRemovalsTestGeneratorB generate: definition.
			                   self generatedMethods ].

	self resetMetamodels.
	definitions with: expectedMethods do: [ :definition :expected |
			FamixRemoteRemovalsTestGeneratorB generate: definition.
			self assertCollection: self generatedMethods hasSameElements: expected.
			self assertEmpty: (FamixRemoteRemovalsTestGeneratorB definition: definition) changesToApply ]
]

{ #category : 'helpers' }
FmxMBGeneratorRemoteRemovalsTest >> classNamed: aSymbol [

	^ self class environment at: aSymbol ifAbsent: [ self fail: ('The class {1} does not exist in the system.' format: { aSymbol }) ]
]

{ #category : 'helpers' }
FmxMBGeneratorRemoteRemovalsTest >> entityA [

	^ self classNamed: #FmxRemoteRemovalsAEntityA
]

{ #category : 'helpers' }
FmxMBGeneratorRemoteRemovalsTest >> generatedMethods [
	"What distinguishes the methods of two images: where each one is, its protocol and its source."

	| packages |
	packages := self generators collect: [ :generator | generator packageName asPackageIfAbsent: [ nil ] ] thenReject: #isNil.
	^ (packages flatCollect: #methods) reject: #isFromTrait thenCollect: [ :method |
			  {
				  method printString.
				  method protocolName.
				  method sourceCode } ]
]

{ #category : 'helpers' }
FmxMBGeneratorRemoteRemovalsTest >> generators [

	^ {
		  FamixRemoteRemovalsTestGeneratorA.
		  FamixRemoteRemovalsTestGeneratorB.
		  FamixRemoteRemovalsTestGeneratorC }
]

{ #category : 'helpers' }
FmxMBGeneratorRemoteRemovalsTest >> removeMetamodels [

	self generators do: [ :generator |
		(generator packageName asPackageIfAbsent: [ nil ]) ifNotNil: [ :package | package removeFromSystem ] ]
]

{ #category : 'helpers' }
FmxMBGeneratorRemoteRemovalsTest >> resetMetamodels [

	self removeMetamodels.
	FamixRemoteRemovalsTestGeneratorA generate
]

{ #category : 'running' }
FmxMBGeneratorRemoteRemovalsTest >> setUp [

	super setUp.
	self resetMetamodels
]

{ #category : 'running' }
FmxMBGeneratorRemoteRemovalsTest >> tearDown [

	self removeMetamodels.
	super tearDown
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testEvolutionOfRelationBetweenRemoteClasses [

	self assertEvolutionLikeNewGeneration: {
			[ :generator | ((generator remoteClass: #EntityA) property: #partner) - ((generator remoteClass: #EntityB) property: #partner) ].
			[ :generator | ((generator remoteClass: #EntityA) property: #next) - ((generator remoteClass: #EntityA) property: #previous) ].
			[ :generator |  ] }
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testEvolutionOfRelationWithRemoteClass [

	self assertEvolutionLikeNewGeneration: {
			[ :generator | "Both sides are renamed"
			((generator remoteClass: #EntityA) property: #locals) -* ((generator newClassNamed: #Local) property: #entity) ].
			[ :generator | "Only the local side is renamed, which changes the code of the remote side"
			((generator remoteClass: #EntityA) property: #renamedLocals) -* ((generator newClassNamed: #Local) property: #renamedEntity) ].
			[ :generator | "The relation moves to another remote class"
			((generator remoteClass: #EntityA) property: #renamedLocals) -* ((generator newClassNamed: #Local) property: #owner) ].
			[ :generator | "The relation moves to a local class"
			((generator remoteClass: #EntityB) property: #renamedLocals) -* ((generator newClassNamed: #Local) property: #owner) ].
			[ :generator |
			((generator newClassNamed: #OtherLocal) property: #renamedLocals) -* ((generator newClassNamed: #Local) property: #owner) ].
			[ :generator | generator newClassNamed: #Local ].
			[ :generator |  ] }
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testEvolutionOfRelationWithRemoteTrait [

	self assertEvolutionLikeNewGeneration: {
			[ :generator |
			((generator remoteTrait: #TraitA) property: #locals) *-* ((generator newTraitNamed: #TLocal) property: #entities) ].
			[ :generator |
			((generator remoteTrait: #TraitA) property: #renamedLocals) *-* ((generator newTraitNamed: #TLocal) property: #renamedEntities) ].
			[ :generator |
			((generator remoteTrait: #TraitA) property: #renamedLocals) *-* ((generator newTraitNamed: #TLocal) property: #owners) ].
			[ :generator |
			((generator remoteTrait: #TraitB) property: #renamedLocals) *-* ((generator newTraitNamed: #TLocal) property: #owners) ].
			[ :generator |
			((generator newTraitNamed: #TOtherLocal) property: #renamedLocals) *-* ((generator newTraitNamed: #TLocal) property: #owners) ].
			[ :generator | generator newTraitNamed: #TLocal ].
			[ :generator |  ] }
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testEvolutionOfRemoteProperty [

	self assertEvolutionLikeNewGeneration: {
			[ :generator | (generator remoteClass: #EntityA) property: #size type: #Number ].
			[ :generator | (generator remoteClass: #EntityA) property: #length type: #Number ].
			[ :generator | (generator remoteClass: #EntityB) property: #length type: #Number defaultValue: 0 ].
			[ :generator | (generator remoteTrait: #TraitA) property: #length type: #Number defaultValue: 0 ].
			[ :generator | (generator remoteTrait: #TraitA) property: #length type: #String ].
			[ :generator |  ] }
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testEvolutionOfTestingMethodOfRemoteSuperclass [
	"A testing method goes on the remote superclass of a local class."

	self assertEvolutionLikeNewGeneration: {
			[ :generator |
				(generator newClassNamed: #Local)
					withTesting;
					superclass: (generator remoteClass: #EntityA) ].
			[ :generator |
				(generator newClassNamed: #Renamed)
					withTesting;
					superclass: (generator remoteClass: #EntityA) ].
			[ :generator |
				(generator newClassNamed: #Renamed)
					withTesting;
					superclass: (generator remoteClass: #EntityB) ].
			[ :generator |
				| trait |
				trait := (generator newTraitNamed: #TLocal)
					         withTesting;
					         yourself.
				(generator newClassNamed: #Renamed)
					superclass: (generator remoteClass: #EntityB);
					addTraitGeneralization: trait ].
			[ :generator | (generator newClassNamed: #Renamed) superclass: (generator remoteClass: #EntityB) ] }
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testGiveBackRelationsTakenFromTheSubmetamodel [
	"Older versions compiled the relations that the submetamodel defines between its own entities as extensions of the package of the composed metamodel. The images they generated still have these methods."

	| definition expectedMethods packageName ownMethods |
	definition := [ :generator |
		              ((generator remoteClass: #EntityA) property: #local) - ((generator newClassNamed: #Local) property: #entity).
		              (generator remoteTrait: #TraitA) property: #size type: #Number ].
	FamixRemoteRemovalsTestGeneratorB generate: definition.
	expectedMethods := self generatedMethods.

	packageName := FamixRemoteRemovalsTestGeneratorB packageName.
	ownMethods := FamixRemoteRemovalsTestGeneratorA packageName asPackage methods select: [ :method |
		              method isFromTrait not and: [ method selector beginsWith: 'own' ] ].
	self assert: ownMethods size equals: 8.
	ownMethods do: [ :method |
			method methodClass
				compile: (method sourceCode copyReplaceAll: '<generated>' with: ('<generated> <package: #''{1}''>' format: { packageName }))
				classified: '*' , packageName ].

	FamixRemoteRemovalsTestGeneratorB generate: definition.

	self assertCollection: self generatedMethods hasSameElements: expectedMethods.
	self assertEmpty: (FamixRemoteRemovalsTestGeneratorB definition: definition) changesToApply
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testKeepHandwrittenMethods [

	self entityA
		compile: 'local ^ 1' classified: '*' , FamixRemoteRemovalsTestGeneratorB packageName;
		compile: 'handwritten ^ 2' classified: '*' , FamixRemoteRemovalsTestGeneratorB packageName;
		compile: 'ownHandwritten ^ 3' classified: 'accessing'.

	FamixRemoteRemovalsTestGeneratorB generate: [ :generator |
		((generator remoteClass: #EntityA) property: #local) - ((generator newClassNamed: #Local) property: #entity) ].
	FamixRemoteRemovalsTestGeneratorB generate.

	self assert: (self entityA >> #local) sourceCode equals: 'local ^ 1'.
	self assert: (self entityA >> #handwritten) sourceCode equals: 'handwritten ^ 2'.
	self assert: (self entityA >> #ownHandwritten) sourceCode equals: 'ownHandwritten ^ 3'
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testKeepMethodsOfAnotherGenerator [

	| definition expectedMethods |
	definition := [ :generator |
		              ((generator remoteClass: #EntityA) property: #other) - ((generator newClassNamed: #Other) property: #entity).
		              (generator remoteTrait: #TraitA) property: #size type: #Number ].
	FamixRemoteRemovalsTestGeneratorC generate: definition.
	FamixRemoteRemovalsTestGeneratorB generate.
	expectedMethods := self generatedMethods.

	FamixRemoteRemovalsTestGeneratorB generate: [ :generator |
		((generator remoteClass: #EntityA) property: #local) - ((generator newClassNamed: #Local) property: #entity) ].
	FamixRemoteRemovalsTestGeneratorB generate.

	self assertCollection: self generatedMethods hasSameElements: expectedMethods.
	self assert: (self entityA >> #other) package name equals: FamixRemoteRemovalsTestGeneratorC packageName
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testKeepRelationsOfTheSubmetamodel [
	"The submetamodel generates the relations that it defines between its own entities, also when these entities are remote for another generator."

	FamixRemoteRemovalsTestGeneratorB generate: [ :generator |
		((generator remoteClass: #EntityA) property: #local) - ((generator newClassNamed: #Local) property: #entity) ].
	self assert: (self entityA >> #ownEntitiesB) package name equals: FamixRemoteRemovalsTestGeneratorA packageName.

	FamixRemoteRemovalsTestGeneratorB generate.
	self assert: (self entityA >> #ownEntitiesB) package name equals: FamixRemoteRemovalsTestGeneratorA packageName
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testRemoveMethodsFromEntitiesOutOfTheSubmetamodels [
	"The class belongs to a metamodel that is not a submetamodel anymore."

	| otherClass |
	FamixRemoteRemovalsTestGeneratorC generate: [ :generator | generator newClassNamed: #Other ].
	otherClass := self classNamed: #FmxRemoteRemovalsCOther.
	otherClass
		compile: 'obsolete

	<generated>
	^ self attributeAt: #obsolete'
		classified: '*' , FamixRemoteRemovalsTestGeneratorB packageName.

	FamixRemoteRemovalsTestGeneratorB generate.

	self deny: (otherClass includesSelector: #obsolete)
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testRemoveObsoleteExtension [

	| generator |
	generator := FamixRemoteRemovalsTestGeneratorB.
	self entityA
		compile: ('obsolete

	<generated>
	<package: #''{1}''>
	^ self attributeAt: #obsolete' format: { generator packageName })
		classified: '*' , generator packageName.

	generator generate.

	self deny: (self entityA includesSelector: #obsolete)
]

{ #category : 'tests' }
FmxMBGeneratorRemoteRemovalsTest >> testRemoveRelationThatTheSubmetamodelDidNotGenerateYet [
	"A relation between two remote classes moved to the submetamodel, and the composed metamodel is generated first. The classes do not have the slots of the relation yet, so the accessors of the submetamodel cannot be compiled."

	| definition expectedMethods |
	definition := [ :generator |
	              ((generator remoteClass: #EntityA) property: #local) - ((generator newClassNamed: #Local) property: #entity) ].
	FamixRemoteRemovalsTestGeneratorB generate: definition.
	expectedMethods := self generatedMethods.

	{
		(self entityA -> #ownEntitiesB).
		((self classNamed: #FmxRemoteRemovalsAEntityB) -> #ownEntityA) } do: [ :association |
			| class name |
			class := association key.
			name := association value.
			class
				removeSelector: name;
				removeSelector: name asSymbol asMutator;
				removeInstVarNamed: name;
				compile: ('{1} <generated> ^ self attributeAt: #{1}' format: { name })
				classified: '*' , FamixRemoteRemovalsTestGeneratorB packageName;
				compile: ('{1}: anObject <generated> self attributeAt: #{1} put: anObject' format: { name })
				classified: '*' , FamixRemoteRemovalsTestGeneratorB packageName ].

	FamixRemoteRemovalsTestGeneratorB generate: definition.
	self deny: (self entityA includesSelector: #ownEntitiesB).
	self deny: (self entityA includesSelector: #ownEntitiesB:).
	self assert: (self entityA includesSelector: #local).

	FamixRemoteRemovalsTestGeneratorA generate.
	FamixRemoteRemovalsTestGeneratorB generate: definition.
	self assertCollection: self generatedMethods hasSameElements: expectedMethods
]
