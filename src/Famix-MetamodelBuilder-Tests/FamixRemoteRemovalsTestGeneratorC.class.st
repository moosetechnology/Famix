"
I am a second generator that adds methods to the entities of `FamixRemoteRemovalsTestGeneratorA`. The tests use me to check that `FamixRemoteRemovalsTestGeneratorB` keeps the methods I generate.

```smalltalk
FamixRemoteRemovalsTestGeneratorC generate: [ :generator |
	(generator remoteClass: #EntityA) - (generator newClassNamed: #Other) ]
```
"
Class {
	#name : 'FamixRemoteRemovalsTestGeneratorC',
	#superclass : 'FamixRemoteRemovalsTestGeneratorB',
	#category : 'Famix-MetamodelBuilder-Tests-GeneratorRessources',
	#package : 'Famix-MetamodelBuilder-Tests',
	#tag : 'GeneratorRessources'
}

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorC class >> packageName [

	<ignoreForCoverage>
	^ 'Famix-MetamodelBuilder-TestsResources-RemoteRemovalsC'
]

{ #category : 'accessing' }
FamixRemoteRemovalsTestGeneratorC class >> prefix [

	<ignoreForCoverage>
	^ #FmxRemoteRemovalsC
]
