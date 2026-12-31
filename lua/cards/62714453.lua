-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62714453, "Ursarctic Polar Star", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute 1 Level 8 \"Ursarctic\" monster from your hand or field and this card; Special Summon 1 Level 7 \"Ursarctic\" Synchro Monster from your Extra Deck, ignoring its Summoning conditions, and if you do, it gains this effect.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "ursarctic" }, kind = "monster", level = 8 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "ursarctic" }, kind = "monster", level = 7, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
