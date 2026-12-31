-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94626871, "Trickstar Black Catbat", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a monster(s) this card points to is destroyed by battle or card effect and sent to the GY, inflict 200 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Each time your opponent takes damage by a \"Trickstar\" monster's effect: Face-up monsters they control lose 200 ATK for each monster this card points to, until the end of this turn.",
    stat = { atk = -200 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "trickstar" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
