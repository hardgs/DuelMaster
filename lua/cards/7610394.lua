-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7610394, "Evil Eye Reemergence", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Familiar of the Evil Eye Token\" (Fiend/DARK/Level 1/ATK 400/DEF 400), or, if \"Evil Eye of Selene\" is in your Spell & Trap Zone, you can Special Summon 2 instead, also for the rest of this turn after this card resolves, you cannot Special Summon monsters, except Fiend monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "familiar of the evil eye token", "evil eye of selene" }, race = "Fiend", attribute = "DARK", kind = "spelltrap", level = 1, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; your opponent cannot target \"Evil Eye\" Spells/Traps you control with card effects this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
