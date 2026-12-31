"
Description
--------------------

I represent a change that would remove methods of a class during a Famix generation.

Examples
--------------------

	FmxMethodRemovals className: FmxMethodRemovals isClassSide: true selectors: {#apply}
 
Internal Representation and Key Implementation Points.
--------------------

    Instance Variables
	selectors:		<aCollectionOfSelectors>		The list of selectors to remove from the class.

"
Class {
	#name : 'FmxMethodRemovals',
	#superclass : 'FmxLazyClassChange',
	#instVars : [
		'selectors'
	],
	#category : 'Famix-MetamodelBuilder-Core-Generation',
	#package : 'Famix-MetamodelBuilder-Core',
	#tag : 'Generation'
}

{ #category : 'instance creation' }
FmxMethodRemovals class >> className: aSymbol isClassSide: aBoolean selectors: aCollection [
	^ self new
		className: aSymbol;
		isClassSide: aBoolean;
		selectors: aCollection;
		yourself
]

{ #category : 'accessing' }
FmxMethodRemovals class >> priority [
	"I should be what happens first. We remove the methods before the slots to avoid undeclared."

	^ 1
]

{ #category : 'accessing' }
FmxMethodRemovals >> apply [
	| class |
	class := self realClass.
	self selectors do: [ :selector | class removeSelector: selector ]
]

{ #category : 'testing' }
FmxMethodRemovals >> removes: aMethodAddition [
	"Return true if I remove the method that the addition in parameter compiles."

	^ className = aMethodAddition className and: [ isClassSide = aMethodAddition isClassSide and: [ selectors includes: aMethodAddition selector ] ]
]

{ #category : 'accessing' }
FmxMethodRemovals >> selectors [
	^ selectors
]

{ #category : 'accessing' }
FmxMethodRemovals >> selectors: anObject [
	selectors := anObject
]
