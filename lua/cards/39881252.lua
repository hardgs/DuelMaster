-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39881252, "Play the Diabell", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish 3 Spells/Traps from your GY, including this card; Special Summon 1 \"Diabell\" monster from your hand or GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "diabell" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
