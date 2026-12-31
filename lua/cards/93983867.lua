-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93983867, "Trick Box", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a face-up \"Performage\" monster(s) you control is destroyed by battle or card effect and sent to the Graveyard: Target 1 monster your opponent controls; take control of it until the End Phase, then Special Summon 1 \"Performage\" monster from your Graveyard to your opponent's field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      local pick = kit.pick(g, { t = "search", who = "me", where = "grave", filter = { names = { "performage" }, kind = "monster" }, n = { min = 1, max = 1 } }, "Choose a monster to Special Summon")
      for i, h in ipairs(pick) do
        if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "attack" }) end
      end
    end,
  }
end)
