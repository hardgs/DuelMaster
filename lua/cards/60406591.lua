-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60406591, "Sinister Seeds", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "destroyed",
    mandatory = true,
    description = "When a monster you control is destroyed by a battle in which you took damage, and it was in face-up Attack Position at the start of the Damage Step and when it was destroyed: Special Summon 1 \"Sinister Seed Token\" (Plant-Type/DARK/Level 1/ATK 100/DEF 100) for every 500 points of battle damage you to",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sinister seed token" }, race = "Plant", attribute = "DARK", kind = "monster", level = 1, isToken = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
