"
A MooseGroupStorageTest is a test class for testing the behavior of MooseGroupStorage
"
Class {
	#name : 'MooseGroupStorageTest',
	#superclass : 'TestCase',
	#category : 'Moose-Core-Tests',
	#package : 'Moose-Core-Tests'
}

{ #category : 'tests' }
MooseGroupStorageTest >> testAddAtBothEndsAfterCompactDoesNotGrow [

	| storage entities first last |
	storage := MooseGroupStorage new.
	entities := (1 to: 100) collect: [ :index | FamixTest1Class new ].
	storage addAll: entities.
	storage compact.

	first := FamixTest1Class new.
	last := FamixTest1Class new.
	storage elements addFirst: first.
	storage add: last.
	self assert: storage elements asArray equals: { first } , entities , { last }.
	self assert: storage elements capacity equals: 110
]

{ #category : 'tests' }
MooseGroupStorageTest >> testCompact [

	| storage entities |
	storage := MooseGroupStorage new.
	entities := (1 to: 100) collect: [ :index | FamixTest1Class new ].
	storage addAll: entities.

	storage compact.
	self assert: storage elements asArray equals: entities asArray.
	self assert: (storage selectAllWithType: FamixTest1Class) asArray equals: entities asArray.
	self assert: storage elements capacity equals: 110.
	self assert: (storage selectAllWithType: FamixTest1Class) capacity equals: 100
]

{ #category : 'tests' }
MooseGroupStorageTest >> testCompactWithSetAsSpecies [

	| storage entities |
	storage := MooseGroupStorage new.
	storage species: Set.
	entities := (1 to: 100) collect: [ :index | FamixTest1Class new ].
	storage addAll: entities.

	storage compact.
	self assertCollection: storage elements hasSameElements: entities.
	self assert: storage size equals: 100
]

{ #category : 'test' }
MooseGroupStorageTest >> testSpecies [

	| groupA anEntity |
	groupA := MooseModel new.
	anEntity := MooseEntity new.
	groupA add: anEntity.
	groupA add: anEntity.
	self assert: groupA size equals: 2.
	groupA entityStorage species: Set.
	self assert: groupA size equals: 1.
]
