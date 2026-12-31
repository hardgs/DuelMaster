-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18597560, "Cybernetic Revolution", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 \"Cyber Dragon\"; Special Summon 1 Fusion Monster from your Extra Deck that lists a \"Cyber Dragon\" monster as material, but it cannot attack directly, and is destroyed during the End Phase of the next turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "cyber dragon" }, race = "Dragon", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
