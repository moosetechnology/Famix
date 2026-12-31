Class {
	#name : 'MooseGroupTest',
	#superclass : 'MooseAbstractGroupTest',
	#category : 'Moose-Core-Tests',
	#package : 'Moose-Core-Tests'
}

{ #category : 'helpers' }
MooseGroupTest >> actualClass [
	^ MooseGroup
]

{ #category : 'tests' }
MooseGroupTest >> testAsMooseGroup [
	group := #(1 2 3) asMooseGroup.
	self assert: (group isKindOf: MooseGroup).
	self assert: group size equals: 3
]

{ #category : 'tests' }
MooseGroupTest >> testAsMooseGroupDoNotCopy [
	self assert: group asMooseGroup identicalTo: group
]

{ #category : 'tests' }
MooseGroupTest >> testAsMooseGroupWithClasses [
	"Non regression test of issue https://github.com/moosetechnology/Moose/issues/1486"

	self shouldnt: [ group := {Object} asMooseGroup ] raise: Error.
	self assert: group size equals: 1.
	self assert: group anyOne equals: Object
]

{ #category : 'tests' }
MooseGroupTest >> testCopyDoesNotShareEntitiesByType [

	| aGroup copy entity |
	entity := FamixTest1Class new.
	aGroup := MooseGroup with: entity.

	copy := aGroup copy.
	copy add: FamixTest1Class new.
	self assert: (aGroup allWithType: FamixTest1Class) asArray equals: { entity }.

	aGroup remove: entity.
	self assert: (copy allWithType: FamixTest1Class) size equals: 2
]

{ #category : 'tests' }
MooseGroupTest >> testDefaultStorageIterator [
	self assert: group entityStorage iterator class equals: IteratorWithCollectionAPI
]

{ #category : 'tests' }
MooseGroupTest >> testDistribution [
	| referenceGroupOfGroups |
	referenceGroupOfGroups := self actualClass new.
	referenceGroupOfGroups add: (self actualClass withAll: #(1 2 3)).
	referenceGroupOfGroups add: (self actualClass withAll: #(4 5 6 7 8)).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 0.
	group := self actualClass withAll: #(1 2 3).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 1.
	group := self actualClass withAll: #(1 2).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 2 / 3.
	group := self actualClass withAll: #(1 2 4 5).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 2 / 3 + (2 / 5)
]

{ #category : 'tests' }
MooseGroupTest >> testDistributionAndEncapsulation [
	| referenceGroupOfGroups |
	referenceGroupOfGroups := self actualClass new.
	referenceGroupOfGroups add: (self actualClass withAll: #(1 2 3)).
	referenceGroupOfGroups add: (self actualClass withAll: #(4 5 6 7 8)).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 0.
	self assert: (group encapsulationOfAGroupOfGroups: referenceGroupOfGroups) equals: 0.
	group := self actualClass withAll: #(1 2 3).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 1.
	self assert: (group encapsulationOfAGroupOfGroups: referenceGroupOfGroups) equals: 1.
	group := self actualClass withAll: #(1 2).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 2 / 3.
	self assert: (group encapsulationOfAGroupOfGroups: referenceGroupOfGroups) equals: 2 / 3.
	group := self actualClass withAll: #(1 2 4 5).
	self assert: (group distributionOverAGroupOfGroups: referenceGroupOfGroups) equals: 2 / 3 + (2 / 5).
	self assert: (group encapsulationOfAGroupOfGroups: referenceGroupOfGroups) equals: 4 / 12 + (4 / 20)
]

{ #category : 'tests' }
MooseGroupTest >> testEntityNamedIfAbsentPutWithCorrectEntityAsParameter [
	| testClass |
	testClass := FamixTest1Class new.
	testClass name: 'MyTestMethod'.
	self
		assert: (group entityNamed: 'MyTestMethod' ifAbsentPut: [ testClass ])
		identicalTo: testClass
]

{ #category : 'tests' }
MooseGroupTest >> testEntityNamedIfAbsentPutWithIncorrectEntityAsParameter [
	| testClass |
	testClass := FamixTest1Class new.
	testClass name: 'MyTestMethod'.
	self
		should:
			[ group entityNamed: 'NonExistingMooseName' ifAbsentPut: [ testClass ] ]
		raise: Error
]

{ #category : 'tests' }
MooseGroupTest >> testExplicitEmptyCreation [
	self assert: ((FamixTypeGroup withAll: #()) isKindOf: FamixTypeGroup)
]

{ #category : 'tests' }
MooseGroupTest >> testInitialization [
	| group1 group2 |
	group1 := self actualClass with: 1.
	group2 := self actualClass with: 1 withDescription: 'Group number 2'.
	self assert: group1 entities equals: group2 entities.
	self assert: group2 description equals: 'Group number 2'.
	self assert: group1 description equals: 'Group'
]

{ #category : 'tests' }
MooseGroupTest >> testIsOfType [
	| mGroup entity object |
	mGroup := MooseGroup new.
	entity := MooseEntity new.
	object := MooseObject new.
	self assert: (mGroup isOfType: MooseAbstractGroup).
	self assert: (entity isOfType: MooseEntity).
	self deny: (object isOfType: MooseEntity).
	self deny: (object isOfType: MooseGroup).
	self deny: (mGroup isOfType: MooseEntity)
]

{ #category : 'tests' }
MooseGroupTest >> testMetadescriptionKeepsExactGroupRegistration [

	| model |
	model := FamixTest1Model new.
	group add: model newClass.
	self assert: group metadescription identicalTo: (model metadescriptionFor: self actualClass)
]

{ #category : 'tests' }
MooseGroupTest >> testMetadescriptionKeepsExactModelAndEntityRegistration [

	| model entity |
	model := FamixTest1Model new.
	entity := model newClass.
	self assert: model metadescription identicalTo: (model metadescriptionFor: model class).
	self assert: entity metadescription identicalTo: (model metadescriptionFor: entity class)
]

{ #category : 'tests' }
MooseGroupTest >> testMetadescriptionOfSpecializedGroup [

	| model entity specializedGroup |
	model := FamixTest1Model new.
	entity := model newClass.
	specializedGroup := FamixTypeGroup with: entity.
	self assert: (model metamodel descriptionOf: FamixTypeGroup ifAbsent: [ nil ]) isNil.
	self
		assert: specializedGroup metadescription
		identicalTo: (model metadescriptionFor: MooseSpecializedGroup)
]

{ #category : 'tests' }
MooseGroupTest >> testMetadescriptionWithoutModel [

	self assert: (group metadescription isKindOf: FM3NullClass)
]

{ #category : 'tests' }
MooseGroupTest >> testNumberOfPackages [

	self assert: group numberOfPackages equals: 0.
	group add: (MooseEntity new copyWithTalent: FamixTPackage).
	group add: (MooseEntity new copyWithTalent: FamixTPackage).
	self assert: group numberOfPackages equals: 2.
	group := MooseModel new.
	group add: (MooseEntity new copyWithTalent: FamixTNamespace).
	group add: (MooseEntity new copyWithTalent: FamixTNamespace).
	self assert: group numberOfPackages equals: 0
]

{ #category : 'tests' }
MooseGroupTest >> testObjectAsMooseGroup [
	group := 42 asMooseGroup.
	self assert: (group isKindOf: MooseGroup).
	self assert: group size equals: 1.
	self assert: group first equals: 42
]

{ #category : 'tests' }
MooseGroupTest >> testRemoveEntityLeavesEntityInItsModel [

	| model entity |
	model := FamixTest1Model new.
	entity := FamixTest1Class new.
	model add: entity.
	group add: entity.

	group removeEntity: entity.
	self assertEmpty: group.
	self assert: entity mooseModel identicalTo: model.
	self assertCollection: (model allWithType: FamixTest1Class) hasSameElements: { entity }
]

{ #category : 'tests' }
MooseGroupTest >> testSort [

	| newGroup |
	group addAll: #( 4 3 1 2 ).
	newGroup := group sort: #yourself ascending.
	"#sort: should sort the receiver."
	self assert: group identicalTo: newGroup.
	self assert: newGroup first equals: 1.
	self assert: newGroup second equals: 2.
	self assert: newGroup third equals: 3.
	self assert: newGroup fourth equals: 4
]

{ #category : 'tests' }
MooseGroupTest >> testSorted [

	| newGroup |
	group addAll: #( 4 3 1 2 ).
	newGroup := group sorted: #yourself ascending.
	"#sorted: should return a new collection and not sort the receiver."
	self deny: group identicalTo: newGroup.
	self assert: newGroup first equals: 1.
	self assert: newGroup second equals: 2.
	self assert: newGroup third equals: 3.
	self assert: newGroup fourth equals: 4.
	self assert: group first equals: 4
]
