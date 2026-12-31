-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10884847, "Zenet-Mose Nekhbet", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, while equipped with an Equip Card.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can discard this card; add 1 \"Zenet\" card from your GY to your hand, except \"Zenet-Mose Nekhbet\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "zenet" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can Special Summon 1 face-up Normal Monster Card from your Spell & Trap Zone, and if you do, equip this card you control to it as an Equip Spell that gives it 2500 ATK.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spelltrap", isNormal = true, faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
