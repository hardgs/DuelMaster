-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90711610, "Goblin Biker Grand Entrance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Goblin\" monster from your Deck to your hand, then you can apply the following effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Detach 1 Xyz Material from a monster on either field, and if you do, Special Sum" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "goblin" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "goblin" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
