-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23213239, "Danger! Disturbance! Disorder!", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your \"Danger!\" monster is destroyed by battle with an opponent's monster: You can destroy that opponent's monster. You can banish 3 \"Danger!\" Spells/Traps with different names from your GY; destroy all cards on the field, also you cannot Special Summon monsters for the rest of this turn, except",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { names = { "danger!" }, kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
