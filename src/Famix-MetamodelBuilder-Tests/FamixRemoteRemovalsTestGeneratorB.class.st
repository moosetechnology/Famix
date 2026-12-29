"
I generate a metamodel that a test can change between two generations. The test gives me a block that defines the metamodel, and I pass myself to it.

My submetamodel is the one of `FamixRemoteRemovalsTestGeneratorA`, so its entities are remote for me.

```smalltalk
FamixRemoteRemovalsTestGeneratorB generate: [ :generator |
	(generator remoteClass: #EntityA) - (generator newClassNamed: #Local) ]
```
"
Class {
	#name : 'FamixRemoteRemovalsTestGeneratorB',
	#superclass : 'FamixTestGenerator',
	#instVars : [
		'definition'
	],
	#category : 'Famix-MetamodelBuilder-Tests-GeneratorRessources',
	#package : 'Famix-MetamodelBuilder-Tests',
	#tag : 'GeneratorRessources'
}

{ #category : 'instance creation' }
FamixRemoteRemovalsTestGeneratorB class >> definition: aBlock [

	^ self new
		  definition: aBlock;
		  yourself
]

{ #category : 'generation' }
FamixRemoteRemovalsTestGeneratorB class >> generate: aBlock [

	(self definition: aBlock) generate
]

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorB class >> packageName [

	<ignoreForCoverage>
	^ 'Famix-MetamodelBuilder-TestsResources-RemoteRemovalsB'
]

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorB class >> prefix [

	<ignoreForCoverage>
	^ #FmxRemoteRemovalsB
]

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorB class >> submetamodels [

	^ { FamixRemoteRemovalsTestGeneratorA }
]

{ #category : 'definition' }
FamixRemoteRemovalsTestGeneratorB >> defineClasses [

	super defineClasses.
	definition value: self
]

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorB >> definition: aBlock [

	definition := aBlock
]

{ #category : 'initialization' }
FamixRemoteRemovalsTestGeneratorB >> initialize [

	super initialize.
	definition := [ :generator |  ]
]

{ #category : 'definition' }
FamixRemoteRemovalsTestGeneratorB >> remoteClass: aName [

	^ self remoteEntity: aName withPrefix: FamixRemoteRemovalsTestGeneratorA prefix
]

{ #category : 'definition' }
FamixRemoteRemovalsTestGeneratorB >> remoteTrait: aName [

	^ self remoteTrait: aName withPrefix: FamixRemoteRemovalsTestGeneratorA prefix
]
