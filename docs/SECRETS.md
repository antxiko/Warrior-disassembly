# Secrets

## The money is for show

Silver, gold, diamonds: 15 chests only raise MONEY. In the whole program **nothing ever reads it**, except the status panel and the tape.

## Good armour stops everything

When you lose a round you only lose hit points if the blow **is greater than your armour**. If not, the round costs nothing, though the armour wears a little.

## The dragon that dies at zero

During the fight, the dragon's remaining hit points are shown below. On the last blow the program meant to print them and misspelt the name: it says `H` instead of `HP`. Since `H` does not exist, **a 0 comes out**, which is exactly what should have.

## The source, in pieces

Among the cartridge's data there are five scraps of the **original program, as text**, with its comments. Two belong to this game: you can recognise the routine that shows the room, and the one that paints the walls, which its author called `WRTPTN`. Another says `N = 24 dots`, and we do not know what it is from.

One of them even gets copied to video memory, stuck to the monster drawings.

## The same emblem

![the emblem](imagenes/saludo.png)

*The very first thing you see, for a moment, at switch-on.* It is the same one, with the same routine, as in [Trial Ski](https://antxiko.github.io/TrialSki-disassembly/), from the same house. We do not know what it says.
