-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48636108, "U.A. Man of the Match", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"F.A.\" card.)\nAfter damage calculation, if your \"U.A.\" or \"F.A.\" monster destroyed an opponent's monster by battle, OR when your \"U.A.\" or \"F.A.\" monster inflicts battle damage to your opponent: Special Summon any number of \"U.A.\" and/or \"F.A.\" monsters with differe",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
