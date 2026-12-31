-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30435145, "Ancient Gear Factory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 1 Level 5 or higher \"Ancient Gear\" monster from your hand, then banish a number of \"Ancient Gear\" monsters from your Graveyard, whose combined Levels are double the revealed monster's, and if you do, if you Normal Summon the revealed monster this turn, you must Normal Smmon it without Tributi",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "ancient gear" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
