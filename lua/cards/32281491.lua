-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32281491, "ZS - Ouroboros Sage", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 non-LIGHT \"Number\" monster from your GY, but negate its effects, and if you do, equip both this card and 1 \"Utopia\" monster you control to it, each as an Equip Spell that gives it 1700 ATK, also you can only declare one attack for the rest ",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "number" }, attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When the monster equipped with this card by this card's effect declares an attack on your opponent's monster: You can double the attacking monster's ATK, but destroy it during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
