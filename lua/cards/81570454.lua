-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81570454, "Infernoble Knight - Roland", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 face-up monster you control; equip this card from your hand to that target as an Equip Spell that gives that card 500 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase, if this card is in the GY because it was sent there this turn: You can add 1 FIRE Warrior monster, except \"Infernoble Knight - Roland\", or 1 Equip Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "infernoble knight - roland" }, race = "Warrior", attribute = "FIRE", kind = "spell", exclude = "infernoble knight - roland" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
