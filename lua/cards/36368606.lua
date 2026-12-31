-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36368606, "Cynet Refresh", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When an opponent's Cyberse monster declares an attack: Destroy all monsters in the Main Monster Zones.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "During the End Phase of this turn, Special Summon from the GY as many Cyberse Link Monsters as possible, to their owner's fields, that were destroyed by this effect. When an opponent's monster activates its effect: You can banish this card from your GY; Cyberse Link Monsters you currently control ar",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
