extends RefCounted

const SONGS := {
	"Mary Had a Little Lamb": [
		"E4", "D4", "C4", "D4", "E4", "E4", "E4",
		"D4", "D4", "D4", "E4", "G4", "G4",
		"E4", "D4", "C4", "D4", "E4", "E4", "E4", "E4",
		"D4", "D4", "E4", "D4", "C4",
	],

	"Hot Cross Buns": [
		"E4", "D4", "C4", "E4", "D4", "C4",
		"C4", "C4", "C4", "C4", "D4", "D4", "D4", "D4",
		"E4", "D4", "C4",
	],
	
	"Ode to Joy": [
		"E4", "E4", "F4", "G4", "G4", "F4", "E4", "D4",
		"C4", "C4", "D4", "E4", "E4", "D4", "D4",
	],
	"Twinkle, Twinkle, Little Star": [
		"C4", "C4", "G4", "G4", "A4", "A4", "G4",
		"F4", "F4", "E4", "E4", "D4", "D4", "C4",
		"G4", "G4", "F4", "F4", "E4", "E4", "D4",
		"G4", "G4", "F4", "F4", "E4", "E4", "D4",
		"C4", "C4", "G4", "G4", "A4", "A4", "G4",
		"F4", "F4", "E4", "E4", "D4", "D4", "C4",
	],
	"London Bridge Is Falling Down": [
		"G4", "A4", "G4", "F4", "E4", "F4", "G4",
		"D4", "E4", "F4", "E4", "F4", "G4",
		"G4", "A4", "G4", "F4", "E4", "F4", "G4",
		"D4", "G4", "E4", "C4",
	],
}


const EASY := ["Mary Had a Little Lamb", "Hot Cross Buns", "Ode to Joy"]
const MEDIUM := ["Twinkle, Twinkle, Little Star", "London Bridge Is Falling Down"]

const MENU_LABELS := {
	"Mary Had a Little Lamb": "Mary Had a\nLittle Lamb",
	"Hot Cross Buns": "Hot Cross Buns",
	"Ode to Joy": "Ode to Joy",
	"Twinkle, Twinkle, Little Star": "Twinkle, Twinkle,\nLittle Star",
	"London Bridge Is Falling Down": "London Bridge",
}
