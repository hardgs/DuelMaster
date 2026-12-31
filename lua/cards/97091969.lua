-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97091969, "Armed Dragon Lightning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an \"Armed Dragon\" monster(s) you control would be destroyed by card effect, you can send this card to the GY instead. You can target 1 \"Armed Dragon\" monster you control, then activate 1 of these effects; \u{25cf} It gains ATK equal to its Level x 100 (even if this card leaves the field).",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "armed dragon" }, race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Armed Dragon\" monster with an equal or lower Level than it from your GY t" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "armed dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
