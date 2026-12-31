// GENERATED from 68406755.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(68406755, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If a face-up \"Triamid\" card(s) you control, except \"Triamid Sphinx\", is destroyed by battle or card effect: You can Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While you control another \"Triamid\" card, this card gains 500 ATK and DEF for each Field Spell Card with a different name in your Graveyard, also monsters your opponent controls cannot attack, except to attack \"Triamid Sphinx\".",
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && t.isMonster());
    },
  });
}, { name: "Triamid Sphinx" });
