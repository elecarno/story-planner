class_name Story
extends Node

var characters: Dictionary = {
	"0": {
		"name": "Yvone Buccheri",
		"col": "#4287f5"
	},
	"1": {
		"name": "Lexi Veillon",
		"col": "#9e66de"
	},
	"2": {
		"name": "Zelda Sarratt",
		"col": "#69c454"
	},
	"3": {
		"name": "Maia Kader",
		"col": "#b8664d"
	}
}


var events: Dictionary = {
	"0": {
		"host": "0",
		"guests": ["1", "2"],
		"position": 0,
		"content": "Yvone gathers Lexi and Zelda in the back room after the gala to compare notes on the missing ledger before anyone else notices it is gone."
	},
	"1": {
		"host": "1",
		"guests": [],
		"position": 0,
		"content": "Alone in the rain-soaked greenhouse, Lexi decodes the margin notes from her grandfather's journal and realizes the meeting spot has changed."
	},
	"2": {
		"host": "2",
		"guests": ["3"],
		"position": 0,
		"content": "Zelda corners Maia at the harbour dock to demand why the cargo manifest was altered—only to discover Maia was trying to delay an ambush."
	},
	"3": {
		"host": "3",
		"guests": ["0", "1", "2"],
		"position": 0,
		"content": "With alarms ringing across the compound, Maia lays out an emergency escape route while tensions flare over who leaked the safe-house coordinates."
	},
	"4": {
		"host": "0",
		"guests": ["3"],
		"position": 1,
		"content": "Yvone strikes a quiet bargain with Maia in the observatory, trading a keycard in exchange for safe passage out of the city before dawn."
	},
	"5": {
		"host": "2",
		"guests": [],
		"position": 1,
		"content": "Zelda wipes down the radio transmitter and logs a final broadcast, unsure whether anyone on the frequency is still listening."
	},
	"6": {
		"host": "1",
		"guests": ["0", "3"],
		"position": 1,
		"content": "Lexi presents the recovered blueprint to Yvone and Maia, forcing a split decision between exposing the syndicate now or waiting for stronger proof."
	},
	"7": {
		"host": "0",
		"guests": ["2"],
		"position": 2,
		"content": "Over cold espresso in the archive vault, Yvone asks Zelda to trace the forged signatures on the municipal bond transfers."
	},
	"8": {
		"host": "3",
		"guests": ["1"],
		"position": 1,
		"content": "Maia meets Lexi on the commuter train platform to hand over a burner phone containing a single timestamped photograph."
	},
	"9": {
		"host": "2",
		"guests": ["0", "1"],
		"position": 2,
		"content": "Zelda wires a makeshift relay on the rooftop and walks Yvone and Lexi through the encrypted packet logs as sirens echo two blocks away."
	},
	"10": {
		"host": "1",
		"guests": [],
		"position": 2,
		"content": "Lexi sorts through water-damaged glass negatives in the darkroom, piecing together a map of the old subterranean rail line."
	},
	"11": {
		"host": "0",
		"guests": ["1", "2", "3"],
		"position": 3,
		"content": "Around a crowded dining table in a locked flat, Yvone calls a truce long enough for everyone to lay out what they stand to lose."
	},
	"12": {
		"host": "3",
		"guests": ["2"],
		"position": 2,
		"content": "Maia slips Zelda an unlabelled ledger page inside a library book, warning her that the harbour patrols now carry biometric scanners."
	},
	"13": {
		"host": "2",
		"guests": [],
		"position": 3,
		"content": "Zelda sits by the dry-dock cranes at first light, soldering a damaged antenna while watching a tugboat slip past the breakwater."
	},
	"14": {
		"host": "1",
		"guests": ["2"],
		"position": 3,
		"content": "Lexi brings botanical samples from the glasshouse to Zelda's workshop, suspecting the ink used on the secret orders reacts to heat."
	},
	"15": {
		"host": "0",
		"guests": [],
		"position": 4,
		"content": "Yvone stands before the floor-to-ceiling study windows at dusk, burning a duplicate set of invitations before the courier arrives."
	},
	"16": {
		"host": "3",
		"guests": ["0", "2"],
		"position": 3,
		"content": "In the boiler room beneath the conservatory, Maia explains to Yvone and Zelda how the security feeds were looped during the blackout."
	},
	"17": {
		"host": "1",
		"guests": ["3"],
		"position": 4,
		"content": "Lexi confronts Maia outside the botanical museum after spotting a familiar coat on the surveillance reel from last night."
	},
	"18": {
		"host": "2",
		"guests": ["1", "3"],
		"position": 4,
		"content": "Zelda tunes the shortwave receiver in the back of her van while Lexi and Maia argue over whether to trust the informant's coordinates."
	},
	"19": {
		"host": "0",
		"guests": ["1"],
		"position": 5,
		"content": "Yvone invites Lexi to a quiet late-night supper, probing gently into what Lexi's grandfather hid inside the greenhouse floorboards."
	},
	"20": {
		"host": "3",
		"guests": [],
		"position": 4,
		"content": "Maia packs a single canvas duffel in the dimly lit motel room, checking the lock twice and leaving her spare key on the dresser."
	},
	"21": {
		"host": "2",
		"guests": ["0"],
		"position": 5,
		"content": "Zelda meets Yvone by the foggy canal lock and hands over a list of shell vessels registered under the same dockmaster."
	},
	"22": {
		"host": "1",
		"guests": ["1"],
		"position": 5,
		"content": "Lexi tests a chemical wash on the margin notes alone, watching faint second-layer coordinates emerge across the damp paper."
	},
	"23": {
		"host": "0",
		"guests": ["2", "3"],
		"position": 6,
		"content": "Yvone presses Zelda and Maia for an honest headcount of allies inside the ministry before the morning press briefing begins."
	},
	"24": {
		"host": "3",
		"guests": ["1", "2"],
		"position": 5,
		"content": "Maia guides Lexi and Zelda through the service tunnel beneath the customs house, showing them where the motion sensors have blind spots."
	},
	"25": {
		"host": "2",
		"guests": ["3"],
		"position": 6,
		"content": "Zelda patches a loose coaxial cable while Maia keeps watch at the stairwell door, trading sharp remarks about old debts."
	},
	"26": {
		"host": "1",
		"guests": ["0", "2", "3"],
		"position": 6,
		"content": "Lexi spreads the recovered blueprint across the table and shows Yvone, Zelda, and Maia a hidden shaft leading straight to the vault."
	},
	"27": {
		"host": "0",
		"guests": ["3"],
		"position": 7,
		"content": "At the edge of the rooftop helipad, Yvone asks Maia whether the keycard bargain bought real safety or only a few hours of breathing room."
	},
	"28": {
		"host": "3",
		"guests": [],
		"position": 6,
		"content": "Maia sits on a crate near the empty freight siding, reading a torn dispatch note as distant floodlights sweep the ridge."
	},
	"29": {
		"host": "2",
		"guests": ["0", "1", "3"],
		"position": 7,
		"content": "Zelda plays back a muffled voice recording from the transmitter, leaving Yvone, Lexi, and Maia silent as a familiar voice comes through."
	},
	"30": {
		"host": "1",
		"guests": ["2"],
		"position": 7,
		"content": "Lexi compares the blueprint's watermarks with Zelda's maritime charts, realizing the facility was built decades before the syndicate claimed it."
	},
	"31": {
		"host": "0",
		"guests": ["1", "2", "3"],
		"position": 8,
		"content": "As dawn breaks over the harbour, Yvone, Lexi, Zelda, and Maia decide who will carry the ledger to the press and who will cover the exit."
	}
}
