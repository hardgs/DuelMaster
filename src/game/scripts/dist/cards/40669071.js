// GENERATED from 40669071.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_self_ok } from '../kit.js';

export default defineCard(40669071, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "link_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is Link Summoned: You can choose unused Main Monster Zones equal to the number of monsters currently in the Extra Monster Zones; those zones cannot be used while this monster is face-up on the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Monsters this card points to gain 500 ATK, also they cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Excode Talker" });
