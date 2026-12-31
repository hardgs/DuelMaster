-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59640711, "Speedroid Den-Den Daiko Duke", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your Graveyard; Special Summon 1 \"Speedroid\" Tuner monster from your hand or Graveyard, except \"Speedroid Den-Den Daiko Duke\".",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "speedroid" }, kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
