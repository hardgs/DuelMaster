-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80921533, "Mausoleum of the Emperor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During any Main Phase: The turn player can pay 1000 LP x the number of monsters normally needed for the Tribute Summon of a monster (max. 2000); that player Normal Summons/Sets that monster without Tributing. (This is their one Normal Summon/Set for that turn. This is not a Tribute Summon.)",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
