"
Just a test about mooseModel root and so on.
"
Class {
	#name : 'MooseModelTest',
	#superclass : 'MooseAbstractGroupTest',
	#category : 'Moose-Core-Tests',
	#package : 'Moose-Core-Tests'
}

{ #category : 'helpers' }
MooseModelTest >> actualClass [
	^ MooseModel
]

{ #category : 'tests' }
MooseModelTest >> testAdd [
	super testAdd.
	self assert: group first mooseModel identicalTo: group
]

{ #category : 'tests' }
MooseModelTest >> testAddAnnouncement [

	| entity announcedEntity |
	entity := MooseEntity new.
	group announcer when: MooseEntityAdded do: [ :a | announcedEntity := a entity ] for: self.

	group add: entity.
	self assert: announcedEntity identicalTo: entity
]

{ #category : 'tests' }
MooseModelTest >> testAsJSONString [

	self assert: MooseModel new asJSONString equals: '[
]'.
	self
		assert: (MooseModel new
				 add: MooseEntity new;
				 asJSONString)
		equals: '[{
	"FM3":"Moose.Entity",
	"id":1
	}
]'
]

{ #category : 'tests' }
MooseModelTest >> testAsMSEString [
	self assert: MooseModel new asMSEString equals: '()'.
	self
		assert:
			(MooseModel new
				add: MooseEntity new;
				asMSEString)
		equals:
			'(
	(Moose.Entity (id: 1)))'
]

{ #category : 'tests' }
MooseModelTest >> testCacheInvalidationAfterAdd [
	self assertEmpty: group allClasses.
	group add: FamixTest2Class new.
	self assert: group allClasses size equals: 1
]

{ #category : 'tests' }
MooseModelTest >> testCacheInvalidationAfterMultipleAddRemove [
	| classA classB |
	classA := FamixTest2Class named: 'ClassA'.
	classB := FamixTest2Class named: 'ClassB'.
	group add: classA.
	self assert: group allClasses size equals: 1.
	group add: classB.
	self assert: group allClasses size equals: 2.
	group remove: classA.
	self assert: group allClasses size equals: 1.
	group add: classA.
	self assert: group allClasses size equals: 2.
	group remove: classA.
	self assert: group allClasses size equals: 1.
	group remove: classB.
	self assertEmpty: group allClasses
]

{ #category : 'tests' }
MooseModelTest >> testCacheInvalidationAfterRemove [
	| class |
	class := FamixTest2Class named: 'AClass'.
	group add: class.
	self assert: group allClasses size equals: 1.
	group remove: class.
	self assertEmpty: group allClasses
]

{ #category : 'tests' }
MooseModelTest >> testCacheInvalidationAfterRemoveEntity [

	| model class |
	model := FamixTest1Model new.
	class := FamixTest1Class new.
	model add: class.
	self assertCollection: (model allWithType: FamixTest1Class) hasSameElements: { class }.

	self assert: (model removeEntity: class) identicalTo: class.
	self assertEmpty: model.
	self assertEmpty: (model allWithType: FamixTest1Class)
]

{ #category : 'tests' }
MooseModelTest >> testCacheInvalidationAfterRemoveFromModel [

	| model class |
	model := FamixTest1Model new.
	class := FamixTest1Class new.
	model add: class.
	self assertCollection: (model allWithType: FamixTest1Class) hasSameElements: { class }.

	self assert: class removeFromModel identicalTo: class.
	self assertEmpty: model.
	self assertEmpty: (model allWithType: FamixTest1Class)
]

{ #category : 'tests' }
MooseModelTest >> testCompact [

	| model class methods |
	model := FamixTest1Model new.
	class := FamixTest1Class new.
	methods := (1 to: 5) collect: [ :index | FamixTest1Method new ].
	class methods addAll: methods.
	model
		add: class;
		addAll: methods.
	self assert: class methods capacity > 5.

	model compact.
	self assert: model entities asArray equals: { class } , methods.
	self assert: class methods asArray equals: methods asArray.
	self assert: class methods capacity equals: 5
]

{ #category : 'tests' }
MooseModelTest >> testDifferenceWithRealCollection [
	"A MooseModel should only contains Moose entities."

	self
		should: [ group addAll: #(1 2 3).
			self assertCollection: (group difference: #(2)) hasSameElements: #(1 3) ]
		raise: Error
]

{ #category : 'tests' }
MooseModelTest >> testExportMetamodelToMSEStream [

	self denyEmpty:
		(String streamContents: [ :s | group exportMetamodelToMSEStream: s ])
]

{ #category : 'tests' }
MooseModelTest >> testInstallCompactsModel [

	| model class |
	model := FamixTest1Model new.
	class := FamixTest1Class new.
	class methods addAll: ((1 to: 5) collect: [ :index | FamixTest1Method new ]).
	model
		add: class;
		addAll: class methods.
	[
		model installWithCache: false.
		self assert: class methods capacity equals: 5 ] ensure: [ MooseModel root remove: model ]
]

{ #category : 'tests' }
MooseModelTest >> testIntersectionWithRealCollection [
	"A MooseModel should only contains Moose entities."

	self
		should: [ group addAll: #(1 2 3).
			group intersection: #(2 3 4) ]
		raise: Error
]

{ #category : 'tests' }
MooseModelTest >> testPrintOn [
	self assert: group printString equals: 'a MooseModel #noname(0)'.
	group name: 'hello'.
	self assert: group printString equals: 'a MooseModel #hello(0)'.
	group name: 'hello2'.
	group add: MooseEntity new.
	self assert: group printString equals: 'a MooseModel #hello2(1)'.
	self assert: self actualClass metamodel printString equals: 'a FMMetaModel'
]

{ #category : 'tests' }
MooseModelTest >> testReferenceModel [
	| parentModel |
	parentModel := self actualClass with: group.
	self assert: group localMooseModel identicalTo: group.
	self assert: group mooseModel identicalTo: parentModel
]

{ #category : 'tests' }
MooseModelTest >> testRemoveAllEntity [
	| mooseModel entity1 entity2 |
	mooseModel := self actualClass new.
	entity1 := MooseEntity new.
	entity2 := MooseEntity new.
	mooseModel add: entity1.
	mooseModel add: entity2.
	mooseModel removeAll.
	self assertEmpty: mooseModel.
	self assert: entity1 mooseModel isNil.
	self assert: entity2 mooseModel isNil
]

{ #category : 'tests' }
MooseModelTest >> testRemoveAnnouncement [

	| entity announcedEntity |
	entity := MooseEntity new.
	group announcer when: MooseEntityRemoved do: [ :a | announcedEntity := a entity ] for: self.
	group add: entity.
	self assert: announcedEntity isNil.
	group remove: entity.
	self assert: announcedEntity identicalTo: entity
]

{ #category : 'tests' }
MooseModelTest >> testRemoveEntity [
	| mooseModel entity |
	mooseModel := self actualClass new.
	entity := MooseEntity new.
	mooseModel add: entity.
	mooseModel remove: entity.
	self assertEmpty: mooseModel.
	self assert: entity mooseModel isNil
]

{ #category : 'tests' }
MooseModelTest >> testRemoveEntityAnnouncement [

	| entity announcedEntities |
	entity := MooseEntity new.
	announcedEntities := OrderedCollection new.
	group announcer when: MooseEntityRemoved do: [ :a | announcedEntities add: a entity ] for: self.
	group add: entity.

	group removeEntity: entity.
	self assert: announcedEntities asArray equals: { entity }
]

{ #category : 'tests' }
MooseModelTest >> testRemoveEntityResetsMooseModel [

	| entity |
	entity := MooseEntity new.
	group add: entity.

	group removeEntity: entity.
	self assert: entity mooseModel isNil
]

{ #category : 'tests' }
MooseModelTest >> testRemoveFromModel [
	| parentModel |
	parentModel := self actualClass with: group.
	self assert: group mooseModel identicalTo: parentModel.
	self assert: group removeFromModel identicalTo: group.
	self assertEmpty: parentModel
]

{ #category : 'tests' }
MooseModelTest >> testRemoveFromModelAnnouncement [

	| entity announcedEntities |
	entity := MooseEntity new.
	announcedEntities := OrderedCollection new.
	group announcer when: MooseEntityRemoved do: [ :a | announcedEntities add: a entity ] for: self.
	group add: entity.

	entity removeFromModel.
	self assert: announcedEntities asArray equals: { entity }
]

{ #category : 'tests' }
MooseModelTest >> testRemoveFromModelResetsMooseModel [

	| entity |
	entity := MooseEntity new.
	group add: entity.

	entity removeFromModel.
	self assert: entity mooseModel isNil
]

{ #category : 'tests' }
MooseModelTest >> testRemoveModelNamedFromRoot [

	| group2 parentModel res |
	group name: 'zork'.
	group2 := self actualClass new.
	group2 name: 'baz'.
	parentModel := self actualClass withAll: {
			               group.
			               group2 }.
	self assert: group mooseModel identicalTo: parentModel.
	self assert: group2 mooseModel identicalTo: parentModel.
	self assert: parentModel size equals: 2.
	res := parentModel removeModelNamed: 'zork'.
	self assert: res name equals: #zork.
	self assert: res mooseModel isNil.
	self deny: (parentModel includes: res).
	self assert: parentModel size equals: 1
]

{ #category : 'tests' }
MooseModelTest >> testRenamedAnnouncement [

	| oldName |
	group announcer when: MooseEntityRenamed do: [ :a | oldName := a oldName ] for: self.
	group name: #somename.
	self assert: oldName equals: #noname.
	group name: #anothername.
	self assert: oldName equals: #somename
]

{ #category : 'tests' }
MooseModelTest >> testRootFolder [
	self assert: group rootFolder equals: Smalltalk imageDirectory asFileReference / 'src' / group name
]

{ #category : 'tests' }
MooseModelTest >> testRootUniqueness [
	self assert: self actualClass root identicalTo: MooseModel root
]

{ #category : 'tests' }
MooseModelTest >> testUnionWithRealCollection [
	self
		should: [ group addAll: #(1 2 3).
			group union: #(2 3 4) ]
		raise: Error
]
