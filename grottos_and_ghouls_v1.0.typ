// Grottos and Ghouls v1.0 — Typst conversion
// Adapted by CuriousBird from The Common GLoG v1.4, written by Hilander

#let accent = rgb("357a0c")
#let paper = rgb("#f3efe6")

#set document(title: "Grottos and Ghouls v1.0", author: "CuriousBird")
#set page(
  numbering: "1",
  footer: context align(center)[
    CC BY-NC-SA \
    #counter(page).display()
  ],
  paper: "us-letter",
  margin: (x: 0.7in, top: 0.8in, bottom: 0.8in),
  columns: 2,
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 9pt, fill: luma(110))
      #emph[Grottos and Ghouls v1.0] #h(1fr) #counter(page).display()
      #v(-0.5em)
      #line(length: 100%, stroke: 0.4pt + luma(180))
    ]
  },
)
#set columns(gutter: 0.3in)
#set text(font: ("Libertinus Serif", "New Computer Modern"), size: 10pt, lang: "en", hyphenate: true)
#set par(justify: true, leading: 0.55em, spacing: 0.7em)
#set list(tight: true, indent: 0.4em, body-indent: 0.5em, marker: [•])
#set enum(tight: true, indent: 0.4em, body-indent: 0.5em)
#show list: set block(above: 0.55em, below: 0.75em)
#show enum: set block(above: 0.55em, below: 0.75em)
#show link: set text(fill: rgb("#1f4e7a"))
#show link: underline

#show heading.where(level: 1): it => {
  v(1.1em, weak: true)
  block(sticky: true, below: 0.7em, width: 100%)[
    #set text(size: 24pt, weight: "bold", fill: accent, tracking: 0.04em)
    #it.body
    #v(-0.55em)
    #line(length: 100%, stroke: 1.2pt + accent)
  ]
}
#show heading.where(level: 2): it => {
  v(1em, weak: true)
  block(sticky: true, below: 0.5em, text(size: 18pt, weight: "bold", fill: accent, it.body))
}
#show heading.where(level: 3): it => {
  v(0.8em, weak: true)
  block(sticky: true, below: 0.6em, text(size: 16pt, weight: "bold", style: "italic", it.body))
}
#show heading.where(level: 4): it => {
  v(0.7em, weak: true)
  block(sticky: true, below: 0.6em, text(size: 14pt, weight: "bold", style: "italic", fill: luma(60), it.body))
}

#let pg(l) = context counter(page).at(l).first()

#let maketitle(t) = place(top + center, scope: "parent", float: true, clearance: 1.2em)[
  #block(width: 100%, stroke: (y: 2pt + accent), inset: (y: 0.8em))[
    #set align(center)
    #text(size: 30pt, weight: "bold", fill: accent, tracking: 0.03em, t)
  ]
]

#let callout(body) = block(
  width: 100%, breakable: false, fill: paper, stroke: 0.6pt + accent,
  radius: 2pt, inset: 7pt, above: 0.8em, below: 0.8em,
  { set par(justify: false); body },
)

#let gtable(cols, aligns, size: none, ..children) = {
  let tight = cols.all(c => c == auto)
  let t = {
    set par(justify: false)
    set text(hyphenate: false)
    set text(size: size) if size != none
    table(
      columns: cols,
      align: (x, y) => aligns.at(x),
      inset: (x: 5pt, y: 3.5pt),
      stroke: (x, y) => (bottom: 0.4pt + luma(190), top: if y == 0 { 0.8pt + accent }),
      fill: (x, y) => if y == 0 { paper },
      ..children,
    )
  }
  block(breakable: children.pos().len() > 60, above: 0.8em, below: 0.9em, if tight { align(center, t) } else { t })
}

#maketitle[Grottos and Ghouls v1.0]

= INTRODUCTION

Grottos and Ghouls is a table-top roleplaying game (TTRPG) about caves (or cave-like structures) and creepy things. More specifically, it is a game where you and your fellow players choose to engage in one or more sessions of make-believe, with the goals of telling a good story and having fun. There is no set win or loss condition, although an engaging story brings the characters consequences for failure and rewards for success. The rules are there to guide you, and to help when an outcome is in doubt. Don't overcomplicate it!

The Grottos and Ghouls system is designed as a simple alternative to much
larger, more complex TTRPGs which you may (or may not!) have played before. It aims for quick character creation and setup, so that you can focus on the adventure. It's also built with a heroic dark fantasy experience in mind, but you can tailor it to your needs.

#strong[To play Grottos and Ghouls, you need]:

#enum(numbering: "1.", tight: true,
  [#strong[A group of players] (4-7 is a common number, one of which will be the Referee],
  [#strong[Dice] in 4, 6, 8, 10, 12, and 20 face counts],
  [#strong[Character sheets and writing tools]],
  [(For Players) #strong[A character concept]],
  [(For Referees) #strong[An adventure and theme]])

== Playing a Character

To play a character, follow the character details on the next page and the class details later in this book to fill out a character sheet (or select a pre-generated one if your Referee provides them). While you do, think of a name for your character and a concept - compare and contrast them with your favourites from friction and real life whenever possible. It may be that you end up playing multiple characters for one reason or another - be prepared!

Your objective in Grottos and Ghouls is to role-play your character the way you think they'd behave. TTRPGs are best when you get a feel for your character and everyone else at the table gets to experience their development with you. The Referee is there to help you in this (they're not an adversary), although they are responsible for ensuring your character follows the same rules as others, which is usually more fun for everybody.

== Playing the Referee

Playing the Referee means that you are responsible for setting the stage for the adventure, adjucating the rules when things are uncertain, and roleplaying the non-player characters (NPCs) and monsters that the group encounters. It can be challenging and a lot of work, but it's also incredibly rewarding - there are few things more satisfying than watching a group of players react in excitement, horror, or laughter to the scenarios you've created. You aren't the players' adversary, but you are responsible for the game's verisimilitude, which includes making decisions about what their adversaries want and do.
#linebreak()
#strong[The most important things you need as a Referee are]:

#enum(numbering: "1.", tight: true,
  [#strong[Honesty]: don't lie or mislead players about rules or the game itself],
  [#strong[Consistency]: when you make a ruling about something non-obvious, write it down and keep it that way, or be up-front with the group about why it needs to change],
  [#strong[Improvisation]: The players will do things you don't expect. Be ready to build off of what they do!])

You'll also need to decide on resources you'll use to set up your adventure for things like magic items, encounters, and maps. There are many great blogs, adventure modules, and entire campaigns available for free and at cost (some are linked below), but don't hesitate to make your own!

== Credits
Grottos and Ghouls is a hack of #link("https://docs.google.com/document/d/1Y55NtRZLKhaLUVFMEozeP9yuL-oyX_VT1wGlpC3Xw7E")[#strong[The Common GLOG v1.4]], written by Hilander (https://hilanderrpgs.bearblog.dev/).
#linebreak()
#linebreak()
The GLoG (Goblin Laws of Gaming) are originally by Arnold Kemp (https://goblinpunch.blogspot.com).
#linebreak()
#linebreak()
Some concepts and content are taken from #link("https://coinsandscrolls.blogspot.com/2019/10/osr-glog-based-homebrew-v2-many-rats-on.html")[#strong[Many Rats on Sticks]], by Skerples (https://coinsandscrolls.blogspot.com/).
#linebreak()
#linebreak()

Other TTRPG content which has influenced this document:

#list(tight: true,
  [Nothic's Eye https://nothicseye.blogspot.com/],
  [d4 Caltrops https://blog.d4caltrops.com/],
  [Mork Borg https://morkborg.com/],
  [Monster Manual Sewn From Pants https://monstermanualsewnfrompants.blogspot.com/])

#linebreak()
Other sources of inspiration for mechanics and themes:
#list(tight: true,
  [Dungeons and Dragons],
  [The Legend of Zelda],
  [The Lord of the Rings],
  [Dark Souls],
  [The Witcher],
  [The Broken Earth Trilogy],
  [The Alien franchise],
  [The Last Kingdom])

== License

Grottos and Ghouls © 2026 by CuriousBird (Trevor Gamblin) is licensed under
CC BY-NC-SA 4.0. To view a copy of this license, visit
https://creativecommons.org/licenses/by-sa/4.0/

#pagebreak()
= CHARACTERS
== Ability Scores
Each character has six abilities: #strong[Strength (STR)], #strong[Dexterity (DEX)], #strong[Constitution (CON)], #strong[Intelligence (INT)], #strong[Wisdom (WIS)], and #strong[Charisma (CHA)]. Set each ability’s score by rolling 4d6, dropping the lowest roll each time.

You may reroll if the total of all your scores is 72 or less.

You may swap 2 scores if you like.

=== Modifiers
Each ability score has a modifier which affects certain rolls and stats.

#gtable((auto, auto,), (left, right,),
  table.header([#strong[Score]],
  [#strong[Modifier]]),
  [3-5],
  [-2],
  [6-8],
  [-1],
  [9-11],
  [0],
  [12-14],
  [+1],
  [15-17],
  [+2],
  [18],
  [+3])

If the short form of an ability (e.g. STR) is mentioned, it is referencing the
ability’s modifier, not the total score.

== Hit Points
Characters begin with 6+CON HP.

== Carry Capacity
Each character has 10+STR slots in their inventory. A slot may carry about 200
coins or what can be held in 1 hand.

Gain 3d6 SP.

== Ancestry
Ancestry grounds your character in the game world. It often says more about how
others will react to them, than who they are. Examples from the
#strong[Dusklands] setting can be found starting on page #pg(<ancestries>).

== Faith
All characters may belong to a Faith if they wish. Faiths have #emph[Tenets],
#emph[Signs], and #emph[Transgressions]. Performing a Tenet while adventuring
grants d4 Favor, while performing a Transgression loses all Favor.

A character may pray for a boon from the object of their Faith once per day by
rolling a d100. If the result is #emph[less than] their Favor, their prayer is
answered in a way the Referee deems fitting, usually involving a Sign of the
Faith. Either way, d10 Favor is lost. The presence of a fitting sacrifice,
dedicated altar, and ordained priest increase the odds of success by 5% each.

== Class
Grottos and Ghouls classes consist of 4 “Templates”, usually listed A, B, C, and D.

At level 1, gain your class’s template A. Beyond level 4, you gain no new
templates (except under special circumstances).

To train in a new class (multiclass), ask your Referee, then pay a Master
of that class 100 GP.

Class descriptions begin on page #pg(<classes>).

=== Archetypes
Each class also offers character themes called “Archetypes”. Choose one from
the class’ list when selecting template A, including when multiclassing.

== Advancement
To gain a level, a character must spend XP equal to 1000\*their current level.

With each level, gain:

#list(tight: true,
  [d6+CON HP (Minimum 1).],
  [On levels 2-4, increase 2 Ability Scores by 1, to a max of 18.],
  [Gain a Class Template, up to 4 total.])

1 XP is gained per #strong[Silver Piece] earned via adventuring, split equally between the party. This includes treasures. Magic Items do not award XP.

#pagebreak()

= THE WARRIOR <classes>
#strong[Gear]: 3 Weapons, Shield, Medium Armour, 3 Rations, 3 Torches, Memento

#strong[Skill]: #emph[Poetry, Heraldry,] or #emph[Horsemanship]

#enum(numbering: "A.", tight: true,
  [Shock, Footwork, +2 HP],
  [Size Up, Technique, +2 HP],
  [Fleet, Fearsome, +2 HP],
  [Master, +2 HP])

#strong[Shock]: Gain #strong[\[templates\]] to attack rolls and deal
#strong[\[templates\]] extra damage, even on a miss.

#strong[Footwork]: When you could move in combat, you may instead attempt a
maneuver such as shoving or grappling.

#strong[Size Up]: With a glance, you can learn the HD, AC, and Physical Attacks
of a creature you see. You may also learn the type and number of combatants at
a recent battle site, who won, and the direction the combatants left in.

#strong[Technique], Gain One Of:

#list(tight: true,
  [#strong[Bulwark]: Shields grant +1 additional AC, and sunder with advantage. You may sunder a shield to negate damage to allies in melee range as a reaction.],
  [#strong[Bane]: Melee attacks gain +1 Shock. You may make a melee attack with advantage, but if you do, the next melee attack against you also gains advantage.],
  [#strong[Dead Eye]: Ranged attacks gain +1 Shock. If you spend an action aiming, your next ranged attack hits on a miss, and is a Critical on a hit.])

Techniques may be learned by paying a master 100 GP or acquiring a rare manual,
then practicing for a month.

#strong[Fleet]: Gain an extra action in combat.

#strong[Fearsome]: Creatures with 2 or less HD won’t attack your party unless
they have a significant advantage or no choice.

#strong[Master]: After dealing a killing blow to a foe, you may steal a feature
from it. You may only perform this action twice, then lose the ability to do
so.

#colbreak()

== Warrior Archetypes

=== Barbarian

#emph["They came from the southern wastes, riding mammoths through the snow. It
  was called the Siege of 10,000 Tusks..."]

#strong[From Strange Lands]: Gain the "Foreign Parts" skill. Once per
adventure, you may choose to know a useful detail about the circumstance you
are in, such as a monster's weakness or the significance of a symbol to the
culture which built a structure. You must explain this to the group (in
character), likely with a mix of awe and contempt.

#strong[Rage]: At the start of your turn, do something dramatic (smash or throw
something, perform a war pose, speak in tongues, etc.) and enter a rage. While
you are enraged:

#enum(numbering: "1.", tight: true,
  [Add +1 damage on attacks and spells],
  [You can only cast damaging spells if you use magic],
  [You remain conscious and ignore Injuries if you have no Fatal Wounds],
  [You are immune to fear effects])

You may choose to end your rage, but only when at least three full turns have
passed since it began, and there are no enemies left standing (allies count if
they've damaged you).

=== Champion

#emph["I have sworn an oath. You have betrayed yours. There is nothing left but to fight."]

#strong[Herald]: You swore an oath to serve a being, group, place, or idea, and
you symbolize them in word and action. Gain the "Diplomacy" skill. When in solo
combat against an enemy, gain +1 AC.

#strong[Indomitable]: Once per rest you may choose to either:

#enum(numbering: "1.", tight: true,
  [Recover 1d6+[templates] hit points],
  [Reroll a save that you've failed])

=== Ranger

#emph["The forest is too quiet, and these tracks are too deep for a bear. We
  should go this way instead..."]

#strong[Wilderness Sense]: Gain the "Navigation" skill. After the Referee gives
you the Omen for an encounter, you can choose to reroll the encounter and get a
different Omen. You have a 50% chance to act even in surprise rounds.

#strong[Crippling Strike]: When you hit an enemy, you may deal minimum damage instead
of rolling. If you do, choose one:

#enum(numbering: "1.", tight: true,
  [The enemy's next attack only deals minimum damage],
  [If appropriate, you can apply an Injury from the Death and Dismemberment (page #pg(<death_and_dismemberment>)) section to them])


#pagebreak()
= THE ROGUE
#strong[Gear]: 2 Daggers, Lockpicks, Rope, \
3 Rations, Mysterious Treasure Map

#strong[Skill]: #emph[Streets, Charlatanry,] or #emph[Song]

#enum(numbering: "A.", tight: true,
  [1 Talent, Backstab],
  [Luck, +1 Talent],
  [Backstab 2d6, +1 Talent],
  [The Great Escape, +1 Talent])

#strong[Talents]: A rogue with a talent simply succeeds at the named task if possible.

They may also attempt the related gambit (in italics) by rolling a d6, succeeding on a 4+. Whenever a new talent is gained, the difficulty of gambits you already know decreases by 1.

#list(tight: true,
  [#strong[Pick Simple Locks]. #emph[Under Pressure - Pick complex or magical locks, or pick a simple lock as an action in combat. Failure jams the lock.]],
  [#strong[Pick Pockets]. #emph[Light Fingers - attempt to pickpocket someone who is aware of you. On failure, they are aware that you took something.]],
  [#strong[Hide]. #emph[Sneak - attempt to move past conscious, searching creatures.]],
  [#strong[Bluff]. #emph[All In - even something completely unbelievable may sound true coming from your lips.]],
  [#strong[Appraise]. #emph[Insight - Learn what a person values most. On failure, they become distrustful of you.]],
  [#strong[Sense Magic]. #emph[Trick Magic - Attempt to slightly alter the way a bit of magic works. On failure, the magic misfires horribly.]])

#strong[Backstab]: If you have advantage on an attack, deal +d6 damage, or +2d6 at C.

#strong[Luck]: You gain a number of Luck Points equal to your Rogue Templates. After you roll a dice, you may spend a luck point to change the dice’s result as you please. Luck is regained when you rest.

#strong[The Great Escape]: Once per adventure, you can choose to completely ignore a negative outcome from an event. This can be a deadly attack, a magic spell, or an unfortunate roll when doing something risky like walking a tightrope over a bottomless pit. However, this may have consequences later, which the Referee will decide.

#colbreak()

== Rogue Archetypes

=== Bard

#emph["No, no, the song goes that the duke drowned in the moat. Nobody said
  which moat..."]

#strong[Well-Travelled]: Gain the "Lore" skill. Once per adventure, you can
declare that an encounter's reaction roll will be made with advantage. People
may recognize you (or that you're talented, at least) and give you discounts on
goods and services, although they'll expect you to grace them with your
presence, perform for them, and so on. It gets tiring.

#strong[Showstopper]: Instead of attacking, perform (sing, recite, insult,
juggle). Each enemy that can see or hear you must save or be distracted until
the start of your next turn. While distracted:

#enum(numbering: "1.", tight: true,
  [Attacks against it have advantage],
  [It cannot notice anyone using Hide or Pick Pockets])

=== Scout

#emph["Thirty of them, maybe more. Two on the wall, and one of those is asleep."]

#strong[Take Point]: Gain the "Recon" skill. When you scout ahead alone, the
Referee tells you one true detail about what you find (numbers, a guard
rotation, an exit). If you are detected, you can always get back to the party
before the enemies act, unless you are cornered.

#strong[Vanish]: After you attack, you may immediately attempt the Sneak gambit
to disappear from view, even if you don't have the Hide talent (roll 6+ in that
case). If you succeed, your next attack has advantage.

=== Thief

#emph["The lock? Oh, I did that ten minutes ago. I was waiting to see if you'd
  notice."]

#strong[Prepared]: Gain the "Fences" skill. Once per adventure, you may reveal
that you already took care of something earlier: you pocketed a small mundane
item, unlatched a window, or swapped a key. The Referee may veto anything you
couldn't plausibly have done.

#strong[Snatch]: When you Backstab, you may give up the bonus damage to take
something the target is holding or wearing (a weapon, a key, a purse) instead.
You may attempt the Light Fingers gambit as an action in combat.

#pagebreak()
= THE MAGE
=== Starting

#strong[Gear]: Staff, Dagger, Spell Focus (1 slot), 3 Rations, robes.

#strong[Skill]: #emph[Herbs, Spirits,] or #emph[Politics]

== Templates
#enum(numbering: "A.", tight: true,
  [Magic, Spell Focus, School, Scribing],
  [Mage Sight, +1 MD, +2 Spells],
  [Chaos, +1 MD, +2 Spells],
  [Control, +1 MD, +2 Spells])

== Features
#strong[Magic]: You gain 1 Magic Dice (MD), which is a d6. Whenever you cast a
Spell, you must invest one or more MD, and roll them. If an MD rolls 3 or less,
it is not spent. Otherwise they are regained when you rest. You may not use
magic while wearing metal armour.

If MD roll doubles, gain Fatigue. If they roll triples, the spell misfires
horribly in a manner chosen by the Referee. The first misfire lasts a day, the
second a moon, and the third forever, unless a way is found to reverse it.

Spells may reference the number of \[dice\] rolled, or \[sum\], \[highest\], or
\[lowest\] of all dice rolled.

#strong[Spell Focus]: You have a spell focus, which is the medium you draw
magical power from. It is defined by your archetype and provides a unique
ability. If you lose it, the only spells you can cast until it's replaced are
your school's cantrip and the last one you used.

#strong[School]: You learned the fundamentals of a magic school from someone,
who learned it from someone, who learned it from someone... Your spell focus
contains 2 random spells from that school, and 1 spell of your choice from that
school. You may use your school’s cantrip freely.

Schools are listed on page #pg(<schools>).

When you gain further spells from this class, roll from those on your school,
rerolling repeats.

#strong[Scribing]: You may add discovered spells to your spell focus. This takes
d6-INT days and rare magical inks worth 20 GP. You may make 1 use of these inks
during downtime from rare parts of monsters with at least 2 HD.

#strong[Mage Sight]: You can see colorful auras surrounding magical items and
effects. If you look a mage in the eyes, you can see how many MD they have.

#strong[Chaos]: Once per day you may regain any number of spent MD instantly.
Roll them and take \[sum\] damage.

#strong[Control]: Twice per day you may change the result of an MD after
rolling it.

#colbreak()

== Mage Archetypes

=== Sorcerer

#emph["Whoosh! Didn't see that one coming. Shame everything's on fire!"]

#strong[Spell Focus]: Your own body. You may regain a spent MD by taking 1 Fatigue.

#strong[Wild Surge]: When you roll doubles on MD, you gain no Fatigue. Instead,
roll 1d6 and consult the table below. Triples still misfire.

#enum(numbering: "1.", tight: true,
  [The spell's \[dice\] counts as 1 higher],
  [Regain 1 spent MD],
  [The spell targets a different person or location, chosen at random],
  [The spell fizzles out],
  [Lose an extra MD, or take \[sum\] damage if you can't],
  [Roll twice and take both results])

=== Warlock

#emph["I feel your power. I am your vessel. I feel your power. I am your vessel..."]

#strong[Spell Focus]: #emph[An ominous talisman. Grants +1 to your group's
  reaction rolls when visible. You always know where it is.]

#strong[Pact]: You are bound to ancient beings, willingly or otherwise. After a
rest, you may spend one minute communing with them. Roll on the spell list of
any school you choose. The resulting spell and the cantrip from that list are
considered known until you summon the spirit again. It may also grant more
spells or other boons if you have something obscure, unique, or macabre to
trade.

=== Wizard

#emph["That's interesting. The enchantment's transmogrification rate is more
  than twice what we expected. Look here, in the appendix..."]

#strong[Spell Focus]: A thick, esoteric tome. Reduce days required to scribe a
spell by one. You know the cantrip from a school of your choice (in addition to
your own).

#strong[Rote Study]: At character creation, pick one of your known spells.
Whenever you cast it, you recover MD on rolls of 4 or less, even if another
effect would make recovery more difficult or impossible.

#pagebreak()

== Schools of Magic <schools>

=== Arcana
#strong[Minor Trick]: You may perform small feats of magic: mend a minor break, clean or soil an object, warm or chill a drink, light a candle, or slowly move an object of ½ slot or less within 30’. Effects are minor and last up to an hour.

#enum(tight: true,
  [Deflection],
  [Dispel Magic],
  [Enchant Tool],
  [Enlarge or Reduce],
  [Fireball],
  [Flesh to Stone],
  [Floating Disc],
  [Knock or Lock],
  [Magic Missile],
  [Sending])

=== Biomancy
#strong[Root]: A creature within 30’ must save or be grappled by roots emerging from the ground. Also, plants won’t harm you.

#enum(tight: true,
  [Awaken],
  [Cloud Call],
  [Enfeeble or Enhance],
  [Polymorph],
  [Speak with Animals],
  [Speak with Plants],
  [Summon Swarm],
  [Thorns],
  [Unstable Evolution],
  [Web])

=== Enchantment
#strong[Whisper]: You may whisper messages that can be heard only by a creature of your choice within 120’.

#enum(tight: true,
  [Berzerk],
  [Bewitch],
  [Cage Memory],
  [Calm Emotions],
  [Faerie Fire],
  [Fog],
  [Illusion],
  [Invisibility],
  [Mask],
  [Mirror Image])

=== Divination
#strong[Glow]: An object you touch glows brightly, emitting 15’ of light for 10 minutes, or until you dismiss it.

#enum(tight: true,
  [Clairvoyance],
  [Detect Evil],
  [Detect Emotions],
  [Dreamwalk],
  [Find Familiar],
  [Find the Path],
  [Premonitions],
  [Read Language],
  [Scry],
  [Third Eye])

=== Mysticism
#strong[Mercy]: You touch a creature with at least one Fatal Wound and remove its oldest Fatal Wound. A creature can benefit from this only once between rests.

#enum(tight: true,
  [Ceremony],
  [Commune],
  [Heal or Harm],
  [Protection from Evil],
  [Quest],
  [Raise Dead],
  [Remove or Inflict Fear],
  [Resistance],
  [Shield],
  [Silence])

=== Necromancy
#strong[Ghostly Hand]: As an action, command an invisible hand that can move up to 30’ within 60’ of you. It has 1 slot.

#enum(tight: true,
  [Cure or Cause Disease],
  [Create Skeleton],
  [False Life],
  [Inflict Wounds],
  [Phantom Limb],
  [Siphon],
  [Speak with Dead],
  [Weakness],
  [Wither],
  [Word of Death])

=== Pyromancy
#strong[Combustion]: You may summon and extinguish small flames. They can be launched for d6 Damage up to 60’, using INT for Hit and Damage rolls.

#enum(tight: true,
  [Burning Hands],
  [Cure or Cause Disease],
  [Fireball],
  [Fog],
  [Grease],
  [Ignite],
  [Light & Shadow],
  [Purify Food & Drink],
  [Wall of Fire],
  [Wither])

=== Storms
#strong[Breeze]: You may call a steady wind within 60’. It can snuff candles, fill a sail, scatter smoke or scent, or carry your voice or a sound up to 120’ in a direction you choose.

#enum(tight: true,
  [Cloud Call],
  [Feather Fall],
  [Fog],
  [Gale],
  [Premonitions],
  [Sending],
  [Shift],
  [Stormbolt],
  [Thunderclap],
  [Windwalk])

=== Summoning
#strong[Beckon]: You call a faint, willing spirit that serves you for 10 minutes. It has 1 HP and 10 AC, moves 30’, and can carry up to 1 slot or perform one simple task at a time, such as holding a torch or opening a door. It cannot attack. You may only have one at a time.

#enum(tight: true,
  [Arcane Armament],
  [Awaken],
  [Banish],
  [Bind Creature],
  [Circle of Protection],
  [Create Skeleton],
  [Find Familiar],
  [Floating Disc],
  [Summon],
  [Summon Swarm])

=== Umbra
#strong[Confusion]: Bleak voices fill the mind of a creature within 60’. It takes d4 damage and must save or take disadvantage on its next test.

#enum(tight: true,
  [Conceal or Reveal],
  [Feather Fall],
  [Invisibility],
  [Light & Shadow],
  [Mage Armor],
  [Remove or Inflict Fear],
  [Shadow Step],
  [Shift],
  [Silence],
  [Windwalk])

#pagebreak()
= ADVENTURING

== Travel
A party may travel by foot or mount up to 8 hours per day. They may travel an additional 4 hours, but take #strong[Fatigue] on the following morning.

People typically travel 3 miles per hour over easy terrain, or ½ that across difficult terrain such as forests and hills.

Some terrain, such as Mountains and Seas, may be impassable without a proper guide or known route.

For each day of travel, one #strong[ration] must be consumed, or a character gains a slot of #emph[hunger], which acts as Fatigue but cannot be removed until you eat.

During travel, the Referee will narrate the party’s surroundings, and may check for encounters each day and night.

== Dungeon Delving
Within a dungeon, each round of exploration lasts about 10 minutes.

After each player takes their turn, they should mark light usage. Without light, the party is #strong[blind] and #strong[helpless].

The Referee may then check for any events or changes within the dungeon. This may be a simple 1-in-6 roll, or another system such as #link("https://goblinpunch.blogspot.com/2023/04/the-underclock-fixing-random-encounter.html")[#strong[the underclock]].

== Encounters
The Referee may roll to determine the encounter’s reaction to the party,
modified by the lead party member’s CHA.

#gtable((auto, 1fr,), (left, left,),
  table.header([#strong[2d6]],
  [#strong[Encounter Reaction]]),
  [2],
  [Immediate Attack, Ambush],
  [3-5],
  [Hostile, Possible Attack],
  [6-8],
  [Uncertain, Confused, Wary],
  [9-11],
  [Uninterested, Distracted, Peaceful],
  [12],
  [Enthusiastically Helpful])

== Tests
If an action is #emph[possible but risky], it may require a Test. Roll a d20,
then add your most relevant ability modifier. You usually do not have to roll
to do something if it’s reasonable and there’s no risk, or the risk can easily
be mitigated.

In a #strong[Contest], both participants roll a test, and the highest roll
wins.

#strong[Skills] may make related tests unnecessary, or grant advantage. For
example, “Horsemanship” makes rolls to calm a horse unnecessary, and grants
advantage on rolls to tame other mounts.

#gtable((auto, auto,), (left, right,),
  table.header([#strong[Challenge]],
  [#strong[Difficulty]]),
  [Difficult],
  [10],
  [Epic],
  [14],
  [Legendary],
  [18])

=== Crits & Fumbles
A 20 on the dice is a #strong[Critical], resulting in the best possible
outcome.

A 1 on the dice is a #strong[Fumble], triggering the worst possible outcome.

=== Advantage & Disadvantage
Depending on the fiction, a character may gain Advantage or Disadvantage on a
roll. In this case, roll twice and take the higher or lower result,
respectively.

=== Saving Throws
#strong[Saving Throws] have a DC of 16. Instead of adding an Ability Modifier
to the roll, add your level.

== Combat
A round of combat lasts 10 seconds.

=== Initiative
The Referee may choose which side acts first, or roll a d6 for each side,
adding the highest WIS of that side.

=== Actions
Each combatant may move (typically 30’) and take 1 action on their turn.

#strong[ATTACK]: Roll a test using your weapon’s ability against the AC of a
valid target. Deal the weapon’s damage dice plus the modifier of the ability.

#strong[On a critical], PCs may #emph[either] double their damage #emph[dice],
or succeed a maneuver in addition to their damage.

While #strong[dual-wielding], you may roll both weapons’ damage and keep the
highest.

#strong[If HP would be reduced below 0], the character must roll on the
#link("https://drive.google.com/file/d/0BxVHEMMjLlZ4V2NabjJvOEZzWDg/edit?resourcekey=0-QxMpZMvdDKNX77CopP_jlg")[#strong[Death
  & Dismemberment]] table. Monsters and hirelings simply die.

#strong[MANEUVER]: Improvisational actions in combat are called
#emph[maneuvers], and can be any non-damaging action. Maneuvers may require a
test or contest.

#strong[On a critical,] the combatant may add an additional effect to their
maneuver, up to a successful attack.

#strong[CAST A SPELL]: Casting a spell #emph[typically] requires an action,
unless the spell says otherwise.

#strong[SPRINT]: Move your speed again.

=== Reactions

Certain situations or abilities may allow a combatant to use a reaction. After
doing so, a combatant must wait until the start of their next turn to use
another.

=== Morale

If a foe falls below ½ health, or sees more than ½ its allies killed, it must
test morale. The Referee rolls 2d6. If the roll exceeds the creature's morale,
it flees. After 2 successes, it fights to the death.

== Conditions

The most common condition is #strong[Fatigue], which fills 1 inventory slot and
inflicts a -1 to all tests. If Fatigue fills your entire inventory, you die.

Attacks that hit #strong[helpless] creatures automatically Crit.

A #strong[grappled] creature cannot move away. A creature that is grappled and
prone may be #strong[pinned] as a subsequent contest.

If senses are removed, checks relying on them automatically fail.

== Rest and Sleep

A character may rest once per day, restoring d6+Level HP, and removing 1
Fatigue. This requires 1 hour of no strenuous actions #emph[#strong[and]]
expending a resource such as a ration or bandages.

A character may add their WIS to one party member’s healing roll each rest.

If an encounter triggers during a rest, it happens before healing or resource
renewal.

A full night's sleep normally restores HP to full and removes 1 + CON Fatigue (minimum 1). However, Injuries persist for their specified duration (see the next section).

#strong[Ability Score Damage] can only be removed with the aid of a healer.

== Death and Dismemberment <death_and_dismemberment>

#text(style: "italic")["Let those who gave body and mind rest what remains." \ -- Ver'kem memorial inscription]

Monsters and NPCs typically die at 0 HP, but depending on the fiction the
Referee may make their status Dying, with death occurring at -3 HP.

A character with 0 HP cannot take any more damage without risk of death and
dismemberment. Further damage is #strong[lethal] damage, resulting in negative
HP, and it requires a roll on the Death and Dismemberment table below, using:

1. #strong[1d6] to determine hit location, unless it's obvious or the hit was magical;
2. #strong[1d12] + #strong[lethal damage] + #strong[\# of current injuries]

The results are cumulative. For example, a character with -3 HP and Cracked Ribs takes 2 more damage, so they roll 1d12+6, get 12, then gain 1 Fatal Wound and the "Crushed" injury.

In the table below, #strong[X] is the roll result:

#gtable((auto, 1fr, 1fr, 1fr,), (center, center, center, center,), size: 9.5pt,
  table.header(
  [#strong[RESULT]], [#strong[1-2 \ LIMB]], [#strong[3-4 \ TORSO]], [#strong[5-6 \ HEAD]]),
  [1+], [Disabled X~Days], [Cracked Ribs X~Days], [Concussed X~Days],
  [11+], [1 Fatal Wound, Mangled], [1 Fatal Wound, Crushed], [1 Fatal Wound, Skullcracked],
  [16+], table.cell(colspan: 3)[X-15 Fatal Wounds])

#gtable((auto, 1fr, 1fr, 1fr, 1fr,), (center, center, center, center, center,), size: 9.5pt,
  table.header(
  [#strong[RESULT]], [#strong[FIRE/ \ COLD]], [#strong[LIGHTNING]], [#strong[TOXINS]], [#strong[MAGIC]]),
  [1+], [Scorched X~Days], [Burned X~Days], [Sickened X~Days], [Warped X~Days],
  [11+], [1 Fatal Wound, Burned], [1 Fatal Wound, Fried], [1 Fatal Wound, Wracked], [1 Fatal Wound, Marked],
  [16+], table.cell(colspan: 4)[X-15 Fatal Wounds])


=== Fatal Wounds

A PC has 3 rounds to clear all their Fatal Wounds or they die. They can attempt
to remove a Fatal Wound on their turn by rolling 1 on a d6. PCs with Fatal
Wounds are unconscious. This does not mean they are quiet or asleep (they can
be screaming and holding a stump), but it means they cannot take conscious or
deliberate actions. Remove oldest Fatal Wounds first. Up to two adjacent allies
can try to remove Fatal Wounds from a dying character by spending their turn
doctoring the wounded PC and then rolling d20+INT against DC 16 (unless they
have a useful skill).

=== Injuries

#strong[Blind:] Cannot see. Always hit by area-of-effect attacks.

#strong[Burned:] Save. If failed, roll on the table below. If passed, lose 1d6
digits and reduce future damage of the appropriate type (acid, fire, ice, etc.)
by 2.
1. Lose 2d6 digits.
2. Lose all but 1 digit.
3. Lose both hands.
4. Lose both feet.
5. Lose both hands, both feet, and nose. -2 Charisma.
6. Lose both hands, both feet, nose, and both eyes. Blind. -2 Charisma.

#strong[Cracked Ribs:] The PC’s maximum HP is reduced by 4 (to a minimum of 1).

#strong[Crushed:] Save. If failed, roll on the table below. If passed, gain an
Interesting Scar.
1. Permanently lose 1 Strength.
2. Permanently lose 1 Dexterity.
3. Permanently lose 1 Constitution.
4. Crushed Throat. Cannot speak louder than a whisper.
5. Crushed Guts. Constitution is 4 for the purposes of holding your breath.
   Cannot swim or dive.
6. Broken Spine. Paralyzed from the neck down. Save to recover after 1d6 days.
If failed, Save again after 1d6 weeks. If both Saves are failed, the PC is
permanently paralyzed.

#strong[Concussed:] The PC’s Wisdom becomes 4 for Initiative.

#strong[Deaf:] Cannot hear. If ambushed, always act last.

#strong[Disabled:] The injured limb becomes unusable. A Disabled arm cannot
hold anything; held items are dropped. A Disabled leg cannot support the PC’s
weight. A PC with two working arms but no working legs can move at 1/20th their
normal Movement.

#strong[Fried:] Save. If failed, roll on the table below. If passed, reduce all future lightning damage by 2 and gain an Interesting Scar.
1. Deaf.
2. Left eye lost. -1 to range attacks. If both eyes lost, Blind.
3. Right eye lost. -1 to range attacks. If both eyes lost, Blind.
4. All items carried lost. Permanently lose 1 from a random stat.
5. Palsied. Permanent -2 to Attack and AC.
6. Lose one hand, one foot, and both eyes. Blind. -2 Charisma.

#strong[Mangled:] Save. If failed, lose the limb. If passed, Save again. If
failed, lose 1 digit. If passed, gain an Interesting Scar.

#strong[Marked:] Save. If failed, any magical attack against the PC
automatically deals double damage or applies a -4 penalty to Save. If passed,
the PC has a permanent -2 to Save against magic, but reduces all incoming magic
damage by 2. They also gain an Interesting Scar (known as a curse-mark).

#strong[Scorched:] Cannot wear armour. Difficulty gripping or climbing.

#strong[Sickened:] Save. If failed, roll on the table below. If passed, no effect.
1. Temporarily lose 1 from a random stat.
2. Temporarily lose 1 from all stats.
3. Temporarily unable to use a random limb and one eye. -1 to range attacks. If
   both eyes disabled, Blind.
4. Temporarily lose 2 from Strength and Constitution.
5. Temporarily Enfeebled. Take double damage from ingested poisons or rotten food.
6. Severe digestive illness. Healing (including rations) half effectiveness.

#strong[Skullcracked:] Save. If failed, roll on the table below. If passed, gain an
Interesting Scar.
1. Permanently lose 1 Intelligence.
2. Permanently lose 1 Wisdom.
3. Permanently lose 1 Charisma.
4. Left eye lost. -1 to range attacks. If both eyes lost, Blind.
5. Right eye lost. -1 to range attacks. If both eyes lost, Blind.
6. Coma. Unconscious. Save to recover after 1d6 days. If failed, Save again after
1d6 weeks. If both Saves are failed, the PC is permanently unconscious.

#strong[Warped:] Cannot benefit from magical effects or healing.

#strong[Wracked:] Save. If failed, roll on the table below. If passed, reduce all future
poison / toxin damage from the same or similar sources by 2 and gain an
Interesting Scar.
1. Permanently lose 1 from a random stat.
2. Permanently lose 1 from all stats.
3. Lose a random limb and one eye. -1 to range attacks. If both eyes lost, Blind.
4. Lose 2 from Strength and Constitution. Gain +1 to Intelligence and Wisdom.
5. Enfeebled. Take double damage from ingested poisons or rotten food.
6. Heart Pain. Cannot run.

#pagebreak()

= DOWNTIME
== Town Services
While most towns can provide food and shelter to helpful adventurers (or those
who spend 5 SP/day), the following services #emph[may] also be available.

#strong[Archives]: If an adventuring party donates a magical item or valuable
artifact to an Archive, they receive no money for it, but gain 1000 XP split
between the party.

#strong[Banks] may store coin for players, but it cannot be accessed while
adventuring.

#strong[Healers]. You may pay a healer 200 SP to attempt to negate the effects
of a permanent injury or halve the time to heal from a lingering wound. There’s
a 4-in-6 chance of success.

#strong[Libraries]: A character may spend 100 SP after each adventure to
#emph[study] a new skill at a library. A character may have 4+INT skills,
minimum 1.

#list(tight: true,
  [Roll 1d20+INT, and add the result to progress toward the skill. Reading a relevant book while adventuring grants d10+INT progress.],
  [When this number reaches 50, the skill is learned.],
  [#strong[Mages may craft spells] using this process. Crafted spells must be approved by 2 Referees.])

#strong[Markets] allow players to purchase any standard gear, and offer the
opportunity to turn a profit by selling trade goods and rare artifacts found in
the wild. There is an x-in-6 chance that someone is buying what you’re selling,
depending on the size of the market. Selling used gear grants you ½ of its
purchase price.

#strong[Merchants] offer rare goods not typically available to characters. They
often wander though, so if one is seen, be sure to check out their goods!

#strong[Ports] supply quick and safe transport to specific destinations for a
cost.

#strong[Sages] can identify a magic item for 200 SP. If an item is cursed,
there is a 4-in-6 chance the sage will realize it.

#strong[Smiths] can repair broken items, resize armour, and personalize weapons
for 50% of the item’s original price. Most smiths won’t touch magic items.

== Factions
Each character may belong to a single Faction, which is a group existing within
the world with specific goals.

Before a campaign, the character may ask the Referee if their Faction has any
additional goals near the adventure. The Referee secretly informs the player if
so.

If the character succeeds in this goal, they gain 200 bonus XP.

Factions may also supply characters with items, information, and followers, at the Referee’s discretion.

#strong[Spend 500 GP]: create a Faction, gain a small base and 3 loyal Recruits with 1 HD each.

== Carousing
#strong[Taverns, Temples, and Libraries] are excellent places to #emph[#strong[exchange SP for XP]] after an adventure.

To do so, spend d8x50 SP, gain the same amount of XP, then make a save or trigger an event.

If you roll more than you can afford, lose all SP, gain XP equal to SP lost, and roll an event.

#gtable((auto, 1fr,), (left, left,),
  table.header([#strong[d6]],
  [#strong[Tavern Carousing Events]]),
  [1],
  [You awake beaten and robbed. Lose 2d12 GP.],
  [2],
  [Horrible hangover. Begin your next adventure with 1d2 Fatigue.],
  [3],
  [You got in a brawl. Begin your next expedition with 1 Fatigue.],
  [4],
  [You can’t remember why, but 1-3: guards, 4-6: the local gangs, have started respecting you.],
  [5],
  [You gain a tattoo. It’s: 1. Terrible, 2. Blasphemous, 3. On your face, 4. Misspelled, 5. Tasteful, 6. Metal],
  [6],
  [Whose gold is this?  #linebreak() Gain 2d12 GP])

#gtable((auto, 1fr,), (left, left,),
  table.header([#strong[d6]],
  [#strong[Library Carousing Events]]),
  [1],
  [A bookshelf fell on you. Start the next expedition with 3 Fatigue.],
  [2],
  [Stumbled upon forbidden knowledge. Haunted by bad dreams. Start the next expedition with 2 Fatigue.],
  [3],
  [Eureka! Gain d20 progress toward a skill of your choice.],
  [4],
  [Found a #link("https://saltygoo.github.io/list/spells")[Random Spell Scroll]!],
  [5],
  [Met a fellow researcher and gained them as a: 1-2. Rival, 3-4. Friend, 5-6. Potential Romance!],
  [6],
  [Found a treasure map! Your Referee must tell you about a treasure somewhere near the adventure.])

#gtable((auto, 1fr,), (left, left,),
  table.header([#strong[d6]],
  [#strong[Temple Carousing Events]]),
  [1],
  [Pressured into a larger donation than you expected. Spend 2d12 GP, or lose d20 Favor.],
  [2],
  [All night vigil. Gain 1d2 Fatigue at the start of your next adventure.],
  [3],
  [You angered some minor spirit, earning their wrath on your next adventure. Roll their #link("https://chartopia.d12dev.com/chart/9696/")[domain].],
  [4],
  [You earned 30 Favor (see Faith) with a minor spirit. Roll their #link("https://chartopia.d12dev.com/chart/9696/")[domain].],
  [5],
  [You caught the eye of a priest or priestess.],
  [6],
  [Impressed a devotee of the temple. Gain a free hireling for life!])

#pagebreak()
= THE MARKET

#gtable((1fr, auto, auto,), (left, left, left,),
  table.header([#strong[ITEM]],
  [#strong[SLOTS]],
  [#strong[COST]]),
  [Arrows, 20],
  [1],
  [2 SP],
  [Bag],
  [-],
  [5 SP],
  [Bolts, 20],
  [1],
  [3 SP],
  [Candles, 6],
  [1/3],
  [1 SP],
  [Cooking Pots],
  [1],
  [3 SP],
  [Crowbar],
  [1],
  [3 SP],
  [Garlic],
  [1/3],
  [1 SP],
  [Grappling Hook],
  [1/3],
  [7 SP],
  [Hammer],
  [1/3],
  [2 SP],
  [Heavy Net],
  [1],
  [5 SP],
  [Holy Symbol],
  [1/3],
  [15 SP],
  [Holy Water],
  [1/3],
  [25 SP],
  [Iron Spikes (10)],
  [1/3],
  [1 SP],
  [Lantern],
  [1],
  [7 SP],
  [Mirror, Steel],
  [1/3],
  [5 SP],
  [Oil, 1 Flask],
  [1/3],
  [2 SP],
  [Pole, 10 Ft.],
  [2],
  [1 SP],
  [Rations, Iron, 3],
  [1],
  [1 SP],
  [Rope, 60’],
  [2],
  [2 SP],
  [Salt, 1 lb],
  [1],
  [1 SP],
  [Tent],
  [2],
  [5 SP],
  [Thieves’ Tools],
  [1/3],
  [15 SP],
  [Tinder Box],
  [1/3],
  [3 SP],
  [Torches, 3],
  [1],
  [1 SP],
  [Whip],
  [1],
  [5 SP],
  [Wine],
  [1/3],
  [2 SP])

#strong[Candles]: Burn for 1 hour each, shedding light in a 10’ radius.

#strong[Torches]: Burn for 1 hour each, shedding light in a 30’ radius.

#strong[Lanterns]: Burn 1 flask of oil every 4 hours, shedding light in a 30’ radius.

== Hirelings
Each PC may bring along a single hireling for each adventure. Hirelings have a set cost per adventure, and typically grant a single useful feature.

Details about hirelings can be found here: #link("https://docs.google.com/document/u/0/d/1vjTdNshWB2CKjF9LmyEu5yw-jyJjvm3bzDtsThj7YBs/edit")[#strong[Hirelings & Retainers]]

== Animals
Each PC may have an animal companion. While riding a mount, a character may use its speed and actions in place of their own.

#strong[Mule], 25 GP, Can carry 15 slots. 40’ move, 1 HD, 8 AC

#strong[Horse, Draft], 40 GP, Can carry 25 slots. 40’ move, 1 HD, 10 AC

#strong[Horse, Riding], 75 GP, Can carry 20 slots, 50’ move, absorbs Fatigue from travel. 2 HD, 12 AC

#strong[Horse, War], 250 GP, Can carry 25 slots, 40’ move. 3 HD, 14 AC, d8+3 Trample, does not flinch in the face of combat, absorbs Fatigue from travel.

#strong[Hound], 30 GP, 1 HD, 10 AC, d6 Bite, 40’ move, 3-in-6 to bark at foes, requires rations.

#strong[Hawk], 40 GP, ½ HD, 12 AC, d4 Talons, 60’ fly

== Weapons
#callout[#strong[MELEE WEAPON EFFECTS]\
Referees #emph[may] allow melee weapons to have 1 extra effect based on their type. \
#strong[Parry], #emph[swords, staves,] as a reaction, reduce melee damage by d4. \
#strong[Crush], #emph[bludgeoning weapons], disable a random appendage on 7+ damage. If the target is wearing hard armour, its AC is instead reduced by 2. \
#strong[Cleave], #emph[axes, large swords,] after slaying an enemy, remaining damage may be applied to another enemy within range. \
#strong[Reach & Brace], #emph[spears, glaives,] the weapon has a 10’ reach. If a foe enters that range, a reaction may be used to attack that foe with this weapon.]

#strong[Unarmed], d2, STR/DEX

#strong[Small Melee], ⅓ Slot, 5 SP, d4, STR/DEX

#strong[Melee], 1 Slot, 10 SP, d6, STR/DEX, may use 2H to increase to d8 DMG

#strong[Large Melee], 2 Slots, 25 SP, d10, STR, 2H

#strong[Huge Melee], 4 Slots, 35 SP, d12, STR, 2H, -3 Initiative, STR 15+

#emph[#strong[Ranged weapons] may fire up to 4x their range at disadvantage.  #strong[Guns] have a 1-step larger damage dice, require an action or move to reload, and are not typically available.]

#strong[Small Ranged], ⅓ Slot, 4 SP, d4, DEX, 40’

#strong[Ranged], 1 Slot, 25 SP, d6, DEX, 2H, 80’

#strong[Large Ranged], 2 Slots, 50 SP, d8, STR/DEX, 2H, 150’

#strong[Heavy Ranged], 2 Slots, 75 SP, d10, DEX, 2H, 100’, Action to load.

== Armour
#strong[None], AC 10+DEX

#strong[Light], 1 Slot, 20 SP, AC 12+DEX

#strong[Medium], 3 Slots, 60 SP, AC 14+DEX (Max 16)

#strong[Heavy], 5 Slots, 150 SP, AC 16, -1 to Initiative, Disadvantage on Stealth

#strong[Shield], 1 Slot, 15 SP, +1 AC, sunder as a reaction to negate d8 damage.

#strong[Helm], 1 Slot, 20 SP, sunder as a free action to reduce a critical strike to a normal strike. Sufficiently Fancy Hats may count as helms.

#strong[Barding] can be purchased for 125 SP, increasing an animal’s AC by 2.

#pagebreak()
= SPELLS BY NAME
#strong[Arcane Armament]: You summon a +\[dice\] magical weapon of your choice that lasts \[sum\] hours. When you use your action to attack with it, you may make an extra attack as a free action.

#strong[Awaken]: A plant within 30’ serves you for \[sum\] hours. While awakened, the plant is aware of its area, can communicate with you, and can attack creatures in melee range with +\[dice\], and a damage dice depending on the size of the plant. Small - d4 | Medium - d6 | Large - d8.

#strong[Banish]: One otherworldly creature within 30 feet must pass a -\[dice\] Save or be forcibly expelled from an area for \[sum\] years. If 4 or more dice are invested the banishment is permanent. Area size grows with each \[dice\]:

#enum(tight: true,
  [Room or Body],
  [Structure or Village],
  [Nation or Region],
  [World])



#strong[Berzerk]: A creature within 30’ must save -\[dice\] or become murderous toward all creatures within sight for \[dice\]\*2 combat rounds. It must use its actions to attack the nearest creature. Whenever you cast this spell, save or take \[dice\] Fatigue.

#strong[Bewitch]: A creature within 60’ must save -\[dice\], or become friendlier toward you for \[sum\] days and forget this spell. Hostile creatures become neutral, and neutral creatures become friendly. Friendly creatures are open to helping you as best they can.

#strong[Bind Creature]: A creature within 60’ must save -\[dice\], or be unable to move or act for \[sum\]\*10 seconds, or until they pass the save at the end of their turn. If 4 \[dice\] are used the effect is permanent after the second failed saving throw, or until you release it.

#strong[Burning Hands]: A cone of flame \[dice\]\*10’ long erupts from your hands. Creatures in it take \[sum\] damage, or ½ as much on a save. Flammable objects ignite.

#strong[Cage Memory]: \[sum\] HD of creatures within 60’ forget one memory of your choice for \[dice\] days. If 4 \[dice\] are used, the memory is forgotten until this effect is dispelled. Targets may attempt a save to remember they’ve forgotten something.

#strong[Calm Emotions]: \[Dice\] creatures within 30’ lose all distracting emotions such as fear, rage, charm, etc.

#strong[Ceremony]: You perform a religious ceremony for up to \[dice\] creatures, that requires a Vow to be made by the targets.  Targets gain +1 AC for \[sum\] days, and if multiple targets are chosen, they can always sense the direction towards the others. If a target breaks their vow, they gain \[dice\] Fatigue. A creature may be affected once per year.

#strong[Circle of Protection]: You create a 10’ Radius circle on the ground. For \[dice\]\*10 minutes, creatures of a type of your choice, (such as undead, demons, humanoids, etc) cannot cross the circle, and no magical effects can cross the circle.

#strong[Clairvoyance]: For \[sum\]\*10 minutes, you can see through the eyes of a creature whose name you know whenever you close your eyes. Intelligent creatures may make a save to be aware of this effect.

#strong[Cloud Call]: You may shift the weather \[dice\] steps. Clear | Cloudy | Precipitating | Stormy. If this causes a storm, or is cast during a storm, you may summon a bolt of lightning dealing \[sum\]\*2 damage to a creature you see.

#strong[Commune]: Speak with an otherworldly being who favors you over the course of 10 minutes, asking \[dice\] questions. They will answer to the best of their ability, but they often speak strangely.

#strong[Conceal or Reveal]: For \[dice\]\*10 minutes, a creature within 30’ is fully ignored by all creatures that see it until it engages them. Alternatively, the creature can see invisible creatures and effects, such as spells and curses.

#strong[Create Skeleton]: Breathe \[sum\] HP into a dry skeleton, giving it new life. It retains no memories of its former life, and rolls a +\[dice\] reaction to you.

#strong[Cure or Cause Disease]: A creature you touch instantly succeeds or fails \[dice\] saves against a disease that exists within 60’. Most creatures carry some form of latent disease.

#strong[Darkness]: A \[dice\]\*10’ radius area within 60’ fills with magical darkness for \[sum\] minutes. No light can shine within it, and creatures inside are blind unless they can see in the dark.

#strong[Deflection]: You can deflect the next \[dice\] attacks aimed at you onto another creature within the original attack’s range, including the attacker. You may cast this as a reaction to being targeted by an attack.

#strong[Detect Emotions]: For \[dice\] hours you can see emotions as colored smoke clinging to folk. Anger is red, disgust is yellow, envy is green, joy is pink, fear is purple, and grief is blue.

#strong[Detect Evil]: For \[sum\] minutes, wicked intentions smell of rot and death.

#strong[Dispel Magic]: A single magical effect within 60’ created with \[dice\] MD or less is permanently removed.

#strong[Dreamwalk]: You fall asleep for 10 minutes and enter the dream of a creature you are familiar with. You may attempt \[dice\] actions within this dream, such as seeing their thoughts or passing a message to them. If they are not sleeping, this spell fails, and all \[dice\] are retained.

#strong[Enchant Tool]: A weapon or tool gains +\[dice\] to attempts using it. Armour gains +\[dice\] to its AC. Effect lasts \[sum\] minutes.

#strong[Enfeeble or Enhance]: A creature you touch must save or take -\[dice\] to rolls using a physical ability score of your choice for \[dice\] minutes, or gains +\[dice\] to those rolls.

#strong[Enlarge or Reduce]: \[Dice\] creatures of your choice within 30’, and any items they are holding or wearing, grow 50% larger or smaller for 10 minutes. While enlarged, their STR cannot be less than +4, their current and max HP increase by \[sum\] and they deal +d6 damage. While reduced, all damage is halved.

#strong[Evil Eye]: A creature you can see within 60’ must save -\[dice\] or suffer ill luck for \[sum\] minutes: its Critical hits become normal hits, and it Fumbles on a 1 or 2.

#strong[Faerie Fire]: A creature you are aware of within 60’ illuminates with bright light for \[sum\] rounds, revealing it and adding +\[dice\] to attacks against it.

#strong[False Life]: You touch the corpse of a creature with no more than \[dice\]\*2 HD to imbue it with false life for \[sum\]\*10 minutes. At the end of the spell's duration, raised creatures must Save or die. The creature obeys the caster for the spell's duration, then is free to pursue its own agenda, though it retains no memories.

#strong[Feather Fall]: Up to \[sum\] creatures of your choice within 60’ are immune to fall damage for \[dice\] minutes. This spell may be cast as a reaction to seeing creatures fall.

#strong[Fetish]: You imbue a small charm of bone, feather, or knotted cord. Its bearer may reroll \[dice\] failed saves before the charm crumbles, or until \[sum\] days pass.

#strong[Find Familiar]: You summon a magical beast with no more than \[dice\] HD. It is intelligent and can communicate with you telepathically while within 6 miles of you. It serves as a loyal follower until its death. You may only have one familiar at a time. Spells you cast can be cast from your familiar’s location as if it were your own.

#strong[Find the Path]: For \[dice\]\*2 hours while under the open sky a glowing path toward a place or object the caster is familiar with appears.

#strong[Fireball]: You launch an explosive ball of flames at a point within 90’. All creatures within \[dice\]\*5’ of that point take \[sum\]+\[dice\] damage, or ½ as much on a save.

#strong[Flesh to Stone]: A creature within 30’ must save -\[dice\] or be turned to stone for \[sum\] hours. A petrified creature cannot move or act and is aware of nothing. Damage dealt to the statue is dealt to the creature when it returns to flesh. If 4 \[dice\] are invested, the effect is permanent until dispelled. Alternatively, you may restore a petrified creature to flesh.

#strong[Flame Blade]: A blade of flame appears in your free hand and burns for \[sum\] minutes. You attack with it using INT, gaining +\[dice\] to hit and dealing d8 damage. It ignites flammable materials.

#strong[Floating Disc]: A floating magical disc appears. It lasts for \[sum\] hours, and will follow the caster at a range of 6 feet. It can hold 20 Slots.

#strong[Fog]: You summon a magical fog that fills a \[dice\]\*10’ radius area of your choice. You can see through it, but other creatures are blind within it. The fog dissipates after \[sum\] minutes.

#strong[Gale]: A violent wind sweeps through a cone 30’ long. Creatures in it must save -\[dice\] or be pushed \[dice\]\*10’ and knocked prone. Small flames are snuffed and loose light objects are blown away.

#strong[Gravity Well]: Gravity within a \[dice\]\*10’ radius area within 60’ pulls toward its center for \[sum\] rounds. Creatures in the area must save or be dragged 30’ toward the center, and loose objects fall toward it. Creatures at the center take \[dice\] damage each round.

#strong[Grease]: Fill \[dice\] jars or 5’ squares with impossibly slippery and flammable grease. If lit, it burns for an hour. The grease cannot be removed without soap and water, but the fire can be put out by rolling on the floor for an entire turn. The grease evaporates after 1 day.

#strong[Guiding Star]: You mark a creature or object you touch with an unseen star. For \[sum\] hours, you know its direction and distance from you, up to \[dice\] miles, even through walls.


#strong[Heal or Harm]: A creature you touch regains or loses \[sum\]+\[dice\] HP, or \[sum\] HP if they are within 60’ but not touched. If 4 or more \[dice\] are invested, the spell can restore a creature to perfect health, including regenerating missing limbs or organs, and nullifying all poisons and disease. It cannot raise the dead.

#strong[Hex]: A creature within 60’ must save -\[dice\] or be cursed for \[sum\] days. Choose one ability score: it takes -\[dice\] to tests using it. The curse ends if you die or you remove it.

#strong[Ignite]: A creature or object within 60’ catches fire. A creature must save -\[dice\] or burn, taking \[dice\] damage at the start of each of its turns until it spends an action to put out the flames. Flammable objects burn.

#strong[Illusion]: You create an illusion no larger than \[dice\]\*10’ square. It may follow a creature or object of your choice, and lasts \[sum\] hours. If 2 \[dice\] are invested, you may cause the illusion to move and make noise as a free action. If 3 \[dice\] are invested, the illusion can fool touch, though not if force is applied. If 4 \[dice\] are invested, the illusion becomes permanent until you dismiss it.

#strong[Inflict Wounds]: \[Dice\] targets within 30 feet must Save or take \[sum\]+\[dice\] DMG, or ½ as much on a success.

#strong[Invisibility]: A creature you touch and all their gear becomes invisible for \[sum\] minutes. Additional items picked up, including blood and dirt, do not turn invisible.

#strong[Knock or Lock]: A lock touched by the caster unlocks, but a loud noise shakes the area. If creatures are nearby, this triggers an encounter on x-in-6, where x is 4-\[dice\]. Alternatively, a closable opening becomes magically sealed by the caster for \[dice\]\*10 minutes. If used on a creature (such as to seal their windpipe) they may attempt a save.

#strong[Light & Shadow]: You create \[dice\] tiny floating spheres that emit 30’ of light or 5’ of darkness for \[sum\] hours. Each sphere follows 1 target. You may dismiss these spheres or change their targets as you please.

#strong[Lodestone]: Metal objects within \[dice\]\*10’ of a point within 60’ are pulled toward it or pushed away from it, your choice each round, for \[sum\] rounds. Creatures wearing or holding metal must save or be moved 10’ or lose their grip on held metal.

#strong[Lullaby]: Your song lulls \[sum\] HD of creatures within 30’ to sleep for \[dice\] minutes unless they save. Sleepers wake if damaged or shaken.

#strong[Mage Armour]: You surround yourself in magical armour. You gain \[dice\] AC for \[sum\] minutes.

#strong[Magic Missile]: \[dice\] arcane darts streak towards targets within 60’. Each dart deals d6+\[dice\] DMG, and hits automatically.

#strong[Mask]: You magically alter a creature’s physical appearance for \[sum\] hours. The illusion is flawless and stands up to touch.

#strong[Mirror Image]: You create \[dice\] impeccable duplicates of yourself that move in unison with you. Whenever you would be hit by an attack, there is a 75% chance it destroys a duplicate instead.

#strong[Nightmare]: A sleeping creature you can name within \[dice\] miles must save -\[dice\] or suffer nightmares. It gains 1 Fatigue and regains no HP or MD from that rest.

#strong[Phantom Limb]: \[Dice\] limbs can’t touch physical objects, only incorporeal ones, for \[dice\] hours or until dispelled.

#strong[Polymorph]: A creature within 30’ must save -\[dice\] or be transformed into a creature of your choice with \[dice\] or less HD for \[sum\]\*10 minutes. If the creature is reduced to 0 HP, it regains its true form at the amount of HP it had prior to polymorphing. Transformed creatures retain their mind. If 4 \[dice\] are invested, the effect is permanent.

#strong[Premonitions]: The next \[dice\]\*2 damaging effects targeting you that have any chance of missing, miss. Lasts \[sum\] hours.

#strong[Protection from Evil]: For \[sum\] minutes, undead and demonic beings take a -\[dice\] penalty to hit creatures within 10’ of you.

#strong[Purify Food & Drink]: \[Sum\] rations or gallons of drink are purified of poison, disease, and alcohol.

#strong[Quest]: A creature that can understand you must save -\[dice\] or be compelled to take on an arduous quest of your choice immediately. Every time they willfully resist the quest, they take 1 Fatigue. Alternatively, you may free a creature from its quest.

#strong[Rain Dance]: After 10 minutes of dancing and chanting, you may turn the weather within \[dice\] miles one step toward Clear or toward Precipitating for \[sum\] hours. This cannot summon lightning.

#strong[Raise Dead]: You touch a dead body and attempt to infuse it with life and recall its soul. This succeeds if the \[highest\] is 5+. If this spell fails, it cannot be used on the same creature again. On a success, the creature springs to life with 5 Fatigue and  -1d4 points from its Ability Scores, distributed however they wish.

#strong[Read Language]: The caster may translate any text they touch for \[sum\] minutes.

#strong[Remove or Inflict Fear]: \[dice\] allies within 60’ lose all fear, or \[sum\] HD of creatures become frightened of a target within 60’ and must flee or hide for \[dice\] minutes.

#strong[Resistance]: A creature within 30’ takes half damage for \[sum\] minutes.

#strong[Scry]: You speak the true name of a creature, and an image of it appears on a reflective surface of your choice within 10 feet. The image shows the creature’s current activity and surroundings, and lasts \[sum\] minutes.

#strong[Sending]: You send a message that can be spoken in \[sum\]\*6 seconds to 1 creature you have spoken to in the past. The message will appear in 24 - \[sum\] hours. It may appear as a dream, a waking vision, or a booming voice only they can hear.

#strong[Shadow Cloak]: For \[sum\] minutes you are wrapped in shadow. In dim light or darkness, you are invisible to creatures more than 10’ away, and you have advantage on Stealth.

#strong[Shadow Step]: Teleport yourself up to 30 feet to a point you can see. Before or after you teleport, deal \[sum\] damage to creatures of your choice within 10 feet, or ½ as much on a save. You may also cast this as a reaction to taking damage.

#strong[Shield]: A creature within 30’ gains a magical shield that will absorb \[sum\]\*2 damage. Lasts \[dice\] hours.

#strong[Shift]: \[Sum\] willing creatures within 30’ are teleported to a location within \[dice\]\*30’. If 3 dice are invested, the targets may be teleported to a teleportation circle you have attuned to.

#strong[Silence]: An area with a 10’ radius centered on a target within 30’ becomes absolutely silent for \[sum\] minutes. Casters within the area cannot use magic.

#strong[Siphon]: When you hit a creature with a melee attack, you may deal an additional \[sum\] damage, and gain ½ the total damage as HP.

#strong[Speak with Animals]: For \[sum\] minutes, animals gain a +\[dice\] reaction to you, and you may understand and be understood by them.

#strong[Speak with Dead]: Ask \[dice\]+\[highest\] questions of a skull or dead body. -1 question to compel true answers and/or hear emotion.

#strong[Speak with Plants]: For \[dice\] hours, you may gather information from plants that they would know, such as recent weather patterns, the presence of particular animal breeds, conversations had nearby, or whether the area has seen any strange magic recently. Plants mainly absorb information through their leaves and roots.

#strong[Stone Shape]: Up to \[dice\] 5’ cubes of stone or earth within 30’ can be shaped like clay. You may open or seal doorways, raise low walls, or carve simple forms.

#strong[Stormbolt]: You hurl a bolt of lightning at one target within 60 feet, inflicting \[sum\] damage, or ½ as much on a save. Repeat this effect against a new target within 30’ of the previous target \[dice\] times.

#strong[Summon]: You pull a creature with \[dice\] HD from any plane of existence to a point within 30’. It remains for \[dice\]\*10 minutes, until it is killed, or until you dismiss it. There is a 1-in-6 chance that it retains its free will. You will know if this happens. Otherwise it serves you however you ask, though it may try to bend your instructions if intelligent.

#strong[Summon Swarm]: Small creatures such as rats, insects, or birds swarm to your area. The swarm will follow your orders for \[dice\] hours. They act as a creature with \[sum\] HP, 10 AC, and may make a +\[dice\] attack, dealing \[dice\]d4 DMG.

#strong[Third Eye]: You create \[dice\] floating eyes at points within 60 feet. Each eye lasts \[sum\]\*10 minutes, has an Armour of 2, 1 HP, and is unaffected by gravity. As an action, you may move an eyeball 30 feet. Whenever you close your eyes, you may choose to see through one of these eyes.

#strong[Thorns]: An area within 30 feet covering \[dice\]\*2 5 foot squares grows thick, impassable thorns. The thorns deal d6 damage to any creature that touches or melees them. Each 5’ square of thorns has 6 HP.

#strong[Thunderclap]: A peal of thunder booms from a point within 60’. Creatures within \[dice\]\*10’ take \[dice\] damage and must save or be Deaf for \[sum\] minutes.

#strong[Tremor]: The ground within \[dice\]\*10’ of you shakes for \[dice\] rounds. Creatures standing in the area must save each round or fall prone. Weak structures may crack.

#strong[Triangulate]: For \[dice\] minutes you perceive the exact geometry of everything within 60’. You know distances precisely, and you can see hidden voids and chambers behind walls, secret doors, and pit traps.

#strong[Unstable Evolution]: Up to \[sum\] willing creatures of your choice within 30 feet gain an animal trait until they next rest, such as claws (d8 DMG), Gills, Fur, Night Vision, Etc. If wings are given, creatures cannot typically carry more than 3+STR slots while flying. Targets also take \[lowest\] DMG as their bodies are mutated.

#strong[Wall of Fire]: A wall of flame \[dice\]\*10’ long and 10’ high appears within 60’ and burns for \[sum\] rounds. Creatures that touch or pass through it take \[dice\]d6 damage.

#strong[Weakness]: A creature within 30’ takes double damage for \[dice\] combat rounds.

#strong[Web]: Fill \[sum\] adjacent 5’ cubes within 60 feet with thick sticky webbing. Creatures in the area or that enter the area must pass a Strength or Dexterity test (DC 12+\[Dice\]) or be caught within the webbing. Spiders and the caster may freely climb on and pass through the webbed space. The web is highly flammable.

#strong[Windwalk]: \[Dice\] willing creatures within 30’ are lifted by the wind for \[sum\]\*10 minutes. You may move each of them 30’ on your turn as a free action, and they do not fall until the spell ends or you cancel it.

#strong[Wither]: A creature you touch takes \[sum\] damage at the start of its turn for \[dice\] turns.

#strong[Word of Death]: You speak an unforgivable word. One creature that can hear you must save -\[dice\] or die. Your max and current HP is lowered by \[highest\], and you gain a cumulative -2 to reactions from good spiritual beings.

#pagebreak()
= DUSKLANDS
#emph[Where Even Time is Lost]

== Lore
#list(tight: true,
  [The Dusklands are mostly ancient, dark forests and river valleys, beneath which hide ruins of lost ages.],
  [The land is contested by three factions: #strong[Aquenia], #strong[The Kaanist Council], and the mysterious, self-titled #strong[Duke of Dusk].],
  [A #strong[series of earthquakes] and an ominous #strong[meteor in the sky] have forced a fragile, often-breached peace.],
  [Folk fear that #strong[a curse] has struck the land. Villages, fortresses, and sacred grounds alike have burned, and the population has been decimated. #strong[Undeath], #strong[ruins], #strong[banditry], and #strong[monsters] have become commonplace.],
  [#strong[A pyromantic cult] calling themselves #strong[The Absolved] have appeared, preaching that #strong[World Death] is near.])

== Ancestries <ancestries>
#list(tight: true,
  [#strong[Nebrunian]: Humans from the southwest. Typically sturdy and pale. Value knowledge. #emph[Gain an extra skill of your choice.]],
  [#strong[Havenian]: Humans from the great city of Haveneast. Dark, straight hair. Fast talkers. Value strength. #emph[Once per day, flip over any dice.]],
  [#strong[Islander]: Humans from the isles. Greenish skin, light blue eyes. Said to be favored by the gods. #emph[Pray with Advantage, swim with ease.]],
  [#strong[Moonkin]: Strange days have found us. Your existence is proof. Look human, but with exaggerated features. #emph[You always know the hour and phase of the moon. Once per day, you may take an extra action on your turn.]],
  [#strong[Durg]: A humanoid made of clay and covered in moss. Hollow voice, faint creaking and clunking while moving. #emph[Natural armour of 12 + DEX. You are very heavy.]])

== Faiths
 
=== The Allfire
#emph[“Even the hungriest, most terrible flame is part of something greater. It is
kin to every tree, every beast, every blade of grass - and to you.”]
 
#list(tight: true,
  [#strong[Tenets]: Exact justice - an eye for an eye. Destroy the undead.
  Leave the world better than you found it.],
  [#strong[Signs]: Fire, Owls, Dreams],
  [#strong[Transgressions]: Ecocide, Necromancy])
 
=== The Songmother
#emph["Let us sing for she who lays the Sun to rest, with her cosmic lullaby..."]

#list(tight: true,
  [#strong[Tenets]: Strive for peace. Celebrate.],
  [#strong[Signs]: Songbirds. Flowers. Dawn.],
  [#strong[Transgressions]: Cause suffering. Infidelity.])

=== The Clan of Fangs
#list(tight: true,
  [#strong[Tenets]: Reject urban life.],
  [#strong[Signs]: Teeth. Claws. Bloody remains.],
  [#strong[Transgressions]: Abandon kin. Use poison.])

==== Avatars
#list(tight: true,
  [#strong[Olgon] (dire wolf): Deceit, thieves. #emph[Signs:] Lone howls.],
  [#strong[Sworg] (sabercat): kings, strategy. #emph[Signs:] Broken fangs, thrones.],
  [#strong[Hlohovah] (cave bear): gluttony, the lost, regret. #emph[Signs:] Caves, empty plates.],
)
 
=== The Children of Storm and Sea
#list(tight: true,
  [#strong[Tenets]: Go boldly into danger. Speak only the truth.],
  [#strong[Signs]: Driftwood. Seaweed. Storms.],
  [#strong[Transgressions]: Bow to nobility.])

==== Avatars
#list(tight: true,
  [#strong[Abisai] (horse): wind, trade. #emph[Signs:] Storm clouds, lost coins, thunder.],
  [#strong[Baalras] (whale): Strength, cleansing. #emph[Signs:] Crashing waves, dark water.],
  [#strong[Liskus] (salmon): athletes, courtship. #emph[Signs:] Floods. Leaping fish.],
  [#strong[Megalu] (giant turtle): healers, time, villages. #emph[Signs:] Mist, slow water.],
)
 
=== The Feathered Brethren
#list(tight: true,
  [#strong[Tenets]: Minimalism. Knowledge is power.],
  [#strong[Signs]: Feathers. Carrion. Dusk.],
  [#strong[Transgressions]: Destroy knowledge. Greed.])
 
==== Avatars
#list(tight: true,
  [#strong[Ichtaca] (owl): forests, fate. #emph[Signs:] Abandoned trails, scraps of fur and feathers.],
  [#strong[Zurn] (crow): plague, transformation. #emph[Signs:] bones, paint, discarded objects.],
  [#strong[Methecus] (terror bird): assassins, exchange. #emph[Signs:] Talons, watching eyes, coin.])
 
=== The Horned Host
#list(tight: true,
  [#strong[Tenets]: Endure hardship. Defend your own.],
  [#strong[Transgressions]: Flee in fear. Waste what is given.])
 
==== Avatars
#list(tight: true,
  [#strong[Umgamet] (mammoth): birth, community. #emph[Signs:] Tusks, pregnancy.],
  [#strong[Wodu] (deer): ancestors, spring. #emph[Signs:] Antlers, blossoms.],
  [#strong[Baduda] (great elk): slavery, strength. #emph[Signs:] Chains, fallen trees.],
  [#strong[Urorath] (dire boar): fear, raiding. #emph[Signs:] Tusks, burnt ruins.],
)
 
=== Strands of the Great Web
The cult of Scorm, spider-god of knowledge, secrets, and manipulation.
#list(tight: true,
  [#strong[Tenets]: Build to last. Record everything.],
  [#strong[Signs]: Webs, ink, locks],
  [#strong[Transgressions]: Burn a book. Reveal a secret.])

// ===================== CHARACTER SHEET (single page, front only) =====================
#let cs-tint = accent.lighten(82%)
#let cs-ink = luma(110)

#let cs-head(t) = block(
  width: 100%, fill: cs-tint, stroke: (bottom: 0.8pt + accent),
  inset: (x: 4pt, y: 2.2pt), below: 3pt,
  align(center, text(size: 9pt, weight: "bold", tracking: 0.08em, fill: accent.darken(35%), upper(t))),
)

// A write-on line with a tiny label underneath
#let cs-fld(label, h: 2em) = stack(spacing: 1.5pt,
  block(width: 100%, height: h, stroke: (bottom: 0.5pt + cs-ink)),
  text(size: 5.8pt, fill: luma(80), tracking: 0.05em, upper(label)),
)

// n ruled lines
#let cs-lines(n, h: 0.5cm) = stack(..range(n).map(_ => block(width: 100%, height: h, stroke: (bottom: 0.35pt + luma(170)))))

// Fills whatever height is left with ruled lines
#let cs-fill(h: 0.5cm) = layout(size => cs-lines(calc.max(1, calc.floor(size.height / h)), h: h))

// Unnumbered ruled lines that fill the remaining height, split into equal columns
#let cs-cols(cols: 2, h: 0.5cm, gutter: 9pt) = layout(size => {
  let n = calc.max(1, calc.floor(size.height / h))
  grid(columns: (1fr,) * cols, column-gutter: gutter,
    ..range(cols).map(_ => stack(..range(n).map(_ => block(width: 100%, height: h, stroke: (bottom: 0.35pt + luma(170)))))))
})

// Numbered spell rows that fill the remaining height
#let cs-spells(h: 0.5cm) = layout(size => {
  let n = calc.max(1, calc.floor(size.height / h))
  stack(..range(1, n + 1).map(i => grid(columns: (0.5cm, 1fr, 1.2cm), column-gutter: 3pt, align: bottom,
    align(left, text(size: 6pt, fill: luma(130))[#i]),
    block(width: 100%, height: h, stroke: (bottom: 0.35pt + luma(170))),
    block(width: 100%, height: h, stroke: (bottom: 0.35pt + luma(170))))))
})

#let cs-box = box(width: 7pt, height: 7pt, stroke: 0.6pt + luma(90), radius: 1pt, baseline: 1pt)

#let cs-stat(label, sub: none, h: 1.05cm) = block(
  width: 100%, height: h, stroke: 0.7pt + accent, radius: 2pt, inset: 2.5pt,
)[
  #text(size: 7pt, weight: "bold", fill: accent.darken(30%), tracking: 0.05em, upper(label))
  #if sub != none { place(bottom + right, text(size: 5pt, fill: luma(100), sub)) }
]

#let cs-abil(short, name) = grid(
  columns: (1fr, 1.3cm, 1.1cm), column-gutter: 4pt, align: horizon,
  [#text(weight: "bold", size: 9.5pt)[#short] #h(2pt) #text(size: 6pt, fill: luma(90))[#upper(name)]],
  block(width: 100%, height: 0.78cm, stroke: 0.7pt + accent, radius: 2pt),
  ellipse(width: 100%, height: 0.78cm, stroke: 0.7pt + luma(90)),
)

#page(columns: 1, header: none, footer: none, margin: (x: 0.4in, y: 0.4in))[
  #set text(size: 8pt)
  #set par(justify: false, leading: 0.5em, spacing: 0.5em)
  #set block(spacing: 0pt)

  #block(width: 100%, height: 100%)[
    #grid(
      rows: (auto, 1fr), row-gutter: 6pt,

      // ---------- HEADER ----------
      [
        #grid(columns: (1fr, auto), align: bottom,
          text(size: 14pt, weight: "bold", fill: accent, tracking: 0.04em)[GROTTOS AND GHOULS],
          text(size: 14pt, weight: "bold", fill: accent, tracking: 0.04em)[CHARACTER SHEET])
        #v(3pt)
      ],

      // ---------- MAIN: 3 COLUMNS ----------
      grid(columns: (1fr, 2.3in, 1fr), column-gutter: 9pt,

        // LEFT
        grid(rows: (auto, auto, 2fr, 1fr, auto), row-gutter: 5pt,
          [
            #cs-head("Identity")
            #stack(spacing: 3.5pt,
              cs-fld("Name"), cs-fld("Ancestry"), cs-fld("Class & Archetype"), cs-fld("Level"), cs-fld("Faith"), cs-fld("Favour"), cs-fld("Faction"), cs-fld("XP"), cs-fld("Next Level (1000 x Lvl)"))
            #v(3pt)
          ],
          [
            #cs-head("Class Templates")
            #for l in ("A", "B", "C", "D") [
              #grid(columns: (auto, auto, 1fr), column-gutter: 3pt, align: top,
                cs-box, text(weight: "bold", size: 8pt)[#l], cs-lines(2, h: 0.46cm))
              #v(2pt)
            ]
          ],
          grid(rows: (auto, 1fr), row-gutter: 3pt, cs-head("Features"), cs-fill()),
          [#cs-head("Skills  (4 + INT)") #cs-cols()
          ],
          [
            #cs-head("Faith")
            #stack(spacing: 3.5pt,
              cs-fld("Tenets"),
              cs-fld("Signs"),
              cs-fld("Transgressions"))
          ]
        ),
        // MIDDLE
        grid(rows: (auto, auto, auto, auto, 1fr), row-gutter: 5pt,
          [
            #cs-head("Abilities")
            #grid(columns: (1fr, 1.3cm, 1.1cm), column-gutter: 4pt,
              [], align(center, text(size: 5.5pt, fill: luma(90))[SCORE]), align(center, text(size: 5.5pt, fill: luma(90))[MOD]))
            #v(1pt)
            #stack(spacing: 3.5pt,
              cs-abil("STR", "Strength"), cs-abil("DEX", "Dexterity"), cs-abil("CON", "Constitution"),
              cs-abil("INT", "Intelligence"), cs-abil("WIS", "Wisdom"), cs-abil("CHA", "Charisma"))
          ],
          [
            #cs-head("Vitals")
            #grid(columns: (1fr, 1fr), column-gutter: 4pt, row-gutter: 4pt,
              cs-stat("HP (Current/Max)", sub: "6 + CON"), cs-stat("AC", sub: "see Armour"),
              cs-stat("Initiative", sub: "d6 + WIS"), cs-stat("Move", sub: "30’"),
              cs-stat("Luck / Resource"), cs-stat("Save", sub: "d20 + LVL vs 16"))
          ],
          [
            #cs-head("Fatigue  (each fills 1 slot)")
            #grid(columns: (1fr,) * 13, column-gutter: 1.5pt,
              ..range(1, 14).map(i => box(width: 100%, height: 0.5cm, stroke: 0.6pt + luma(90), radius: 1pt,
                align(center + horizon, text(size: 5.5pt, fill: luma(130))[#i]))))
          ],
          grid(rows: (auto, auto, auto, auto), row-gutter: 3pt,
            cs-head("Fatal Wounds & Injuries"),
            grid(columns: (1fr, 1fr, 1fr), column-gutter: 4pt,
              ..range(3).map(_ => align(center, stack(spacing: 1pt,
                ellipse(width: 0.6cm, height: 0.6cm, stroke: 0.7pt + luma(90)),
                text(size: 5.5pt, fill: luma(90))[FATAL WOUND])))),
            cs-fld("Injury"),
            cs-fld("Injury")),
          // ---------- MAGIC ----------
          grid(rows: (auto, auto, 1fr, 9fr), row-gutter: 4pt,
            cs-head("Magic"),
            [
              #stack(spacing: 3.5pt,
                grid(columns: (1fr,) * 4, column-gutter: 4pt,
                  ..range(4).map(_ => align(center, stack(spacing: 3pt,
                    box(width: 0.85cm, height: 0.85cm, stroke: 0.9pt + accent, radius: 3pt,
                      align(center + horizon, text(size: 8pt, fill: luma(150))[d6])),
                    text(size: 5.5pt, fill: luma(90))[MD])))),
                grid(columns: (1fr,) * 4, column-gutter: 4pt,
                  ..range(4).map(_ => align(center, stack(spacing: 3pt,
                    box(width: 0.85cm, height: 0.85cm, stroke: 0.9pt + accent, radius: 3pt,
                      align(center + horizon, text(size: 8pt, fill: luma(150))[d6])),
                    text(size: 5.5pt, fill: luma(90))[MD]))))
              )
              #v(4pt)
              #cs-fld("Spell Focus")
              #v(2pt)
              #cs-fld("School")
              #v(2pt)
              #cs-fld("Cantrip")
            ],
            cs-head("Spells"),
            cs-spells(h: 0.5cm)),
        ),

        // RIGHT
        grid(rows: (auto, auto, 1fr, 2fr), row-gutter: 5pt,
          [
            #cs-head("Bag  (10 + STR slots)")
            #grid(columns: (0.5cm, 1fr, 1.2cm), column-gutter: 3pt,
              [], text(size: 5.8pt, fill: luma(80), tracking: 0.05em)[ITEM],
              align(center, text(size: 5.8pt, fill: luma(80), tracking: 0.05em)[SLOTS]))
            #for i in range(1, 17) [
              #grid(columns: (0.5cm, 1fr, 1.2cm), column-gutter: 3pt, align: bottom,
                align(right, text(size: 6pt, fill: luma(130))[#i]),
                block(width: 100%, height: 0.5cm, stroke: (bottom: 0.35pt + luma(170))),
                block(width: 100%, height: 0.5cm, stroke: (bottom: 0.35pt + luma(170))))
            ]
            #v(2pt)
            #grid(columns: (1fr, 1.2cm, auto, 1.2cm), column-gutter: 3pt, align: horizon,
              align(right, text(size: 6.5pt, weight: "bold")[SLOTS USED]),
              block(width: 100%, height: 0.5cm, stroke: 0.7pt + accent, radius: 2pt),
              text(size: 6.5pt, weight: "bold")[/],
              block(width: 100%, height: 0.5cm, stroke: 0.7pt + accent, radius: 2pt))
          ],
          [
            #cs-head("Wealth")
            #grid(columns: (1fr, 1fr), column-gutter: 6pt, cs-stat("GP", h: 0.8cm), cs-stat("SP", h: 0.8cm))
          ],
          grid(rows: (auto, 1fr), row-gutter: 3pt, cs-head("Hirelings & Animals"), cs-fill()),
          grid(rows: (auto, 1fr), row-gutter: 3pt, cs-head("Notes & Contacts"), cs-fill()),
        ),
      ),
    )
  ]
]
