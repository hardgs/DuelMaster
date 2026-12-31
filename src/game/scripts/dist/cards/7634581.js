// GENERATED from 7634581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_matches } from '../kit.js';

export default defineCard(7634581, (c) => {
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "battle_destroyed",
    description: "If a Normal Monster you control is destroyed by battle, you can Special Summon this card from your hand.",
    condition: (g) => {
      let $0;
      return (T($0 = (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        kind: "monster",
        isNormal: true,
      }, g.event.card, g))) ? (g.freeMonsterZones(g.player) > 0) : $0);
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
    description: "This card gains 1000 ATK for each monster your opponent controls.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Face-up Level 4 Normal Monsters on the field cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        level: 4,
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "Orichalcos Shunoros" });
