"
I generate a small metamodel of two classes and two traits. `FamixRemoteRemovalsTestGeneratorB` and `FamixRemoteRemovalsTestGeneratorC` add relations and properties to my entities, which are remote for them.

My two classes also have a relation of my own, which the other generators must not touch.

```smalltalk
FamixRemoteRemovalsTestGeneratorA generate
```
"
Class {
	#name : 'FamixRemoteRemovalsTestGeneratorA',
	#superclass : 'FamixTestGenerator',
	#category : 'Famix-MetamodelBuilder-Tests-GeneratorRessources',
	#package : 'Famix-MetamodelBuilder-Tests',
	#tag : 'GeneratorRessources'
}

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorA class >> packageName [

	<ignoreForCoverage>
	^ 'Famix-MetamodelBuilder-TestsResources-RemoteRemovalsA'
]

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorA class >> prefix [

	<ignoreForCoverage>
	^ #FmxRemoteRemovalsA
]

{ #category : 'definition' }
FamixRemoteRemovalsTestGeneratorA >> defineClasses [

	super defineClasses.
	builder newClassNamed: #EntityA.
	builder newClassNamed: #EntityB
]

{ #category : 'definition' }
FamixRemoteRemovalsTestGeneratorA >> defineRelations [

	super defineRelations.
	((builder classNamed: #EntityA) property: #ownEntitiesB) -* ((builder classNamed: #EntityB) property: #ownEntityA).
	((builder traitNamed: #TraitA) property: #ownTraitsB) *-* ((builder traitNamed: #TraitB) property: #ownTraitsA)
]

{ #category : 'definition' }
FamixRemoteRemovalsTestGeneratorA >> defineTraits [

	super defineTraits.
	builder newTraitNamed: #TraitA.
	builder newTraitNamed: #TraitB
]
