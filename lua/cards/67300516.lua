-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67300516, "Red-Eyes Wyvern", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your End Phase, if you did not Normal Summon/Set a monster this turn: You can banish this card from your Graveyard; Special Summon 1 \"Red-Eyes\" monster from your Graveyard, except \"Red-Eyes B.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "red-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
