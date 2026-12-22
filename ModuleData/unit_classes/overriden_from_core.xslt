<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  	<xsl:template match="@*|node()">
    	<xsl:copy>
      		<xsl:apply-templates select="@*|node()"/>
    	</xsl:copy>
  	</xsl:template>
  	<!--BASE-->
    <xsl:template match="UnitClass[@id='armed_peasant']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armed_peasant_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">0</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_cloth_tunic"/><Item id="mp_bandit_leather_water_flask"/><Item id="mp_bandit_envelope_dress_v2"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armed_peasant_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">0</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sp_leather_apron"/><Item id="mp_vlandia_bandit_b"/><Item id="mp_vlandia_bandit_a"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armed_peasant_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">0</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_bandit_0"/><Item id="b2_gambeson_0"/><Item id="mp_layered_leather_tunic"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='man_at_arms']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">man_at_arms_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">15</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_vlandia_bandit_a"/><Item id="b2_bandit_0"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">man_at_arms_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">15</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_empire_warrior_padded_armor_e_2"/><Item id="b2_padded_coat_0"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">man_at_arms_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">15</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_templar_1"/><Item id="b2_templar_2"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='sergeant_at_arms']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">sergeant_at_arms_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">20</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_empire_warrior_padded_armor_e_2"/><Item id="b2_padded_coat_0"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">sergeant_at_arms_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">20</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_templar_3"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">sergeant_at_arms_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">20</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_sacoat2"/><Item id="sa_sacoat1"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='captain']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_templar_3"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_sacoat3"/><Item id="b2_coat_of_plates_over_mail"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_coat_of_plates1_c"/><Item id="sa_coat_of_plates5_c"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_coat_of_plates4_c"/><Item id="sa_coat_of_plates3_c"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='peasant_archer']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">archer_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">15</xsl:attribute>
            <Cost><Resource id="armaments" amount="16"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
                <WeaponGroup id="human_archer"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='free_archer']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">archer_human_200hp</xsl:attribute>
            <xsl:attribute name="armament_cost">20</xsl:attribute>
            <Cost><Resource id="armaments" amount="16"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
                <WeaponGroup id="human_archer"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='master_archer']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">archer_human_250hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="16"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
                <WeaponGroup id="human_archer"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='mounted_sergeant']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">mounted_sergeant_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_layered_leather_tunic"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">mounted_sergeant_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_leather_scale_armor"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">mounted_sergeant_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_studded_leather_over_aketon"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='mounted_sergeant']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_brown"/>
			<Item id="rp_horse_gold"/>
			<Item id="rp_horse_white"/>
			<Item id="rp_horse_grey"/>
			<Item id="rp_horse_darkgrey"/>
			<Item id="rp_horse_black"/>
            <Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='squire']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">squire_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_leather_scale_armor"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">squire_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_studded_leather_over_aketon"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">squire_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='squire']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
            <Item id="rp_horse_heavy_white"/>
            <Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
            <Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
  	<!--BASE-MOUSSILLON VERSION-->
    <xsl:template match="UnitClass[@id='armed_peasant_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armed_peasant_moussillon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">0</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_cloth_tunic"/><Item id="mp_bandit_leather_water_flask"/><Item id="mp_bandit_envelope_dress_v2"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armed_peasant_moussillon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">0</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sp_leather_apron"/><Item id="mp_vlandia_bandit_b"/><Item id="mp_vlandia_bandit_a"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armed_peasant_moussillon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">0</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_bandit_0"/><Item id="b2_gambeson_0"/><Item id="mp_layered_leather_tunic"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='man_at_arms_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">man_at_arms_moussillon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">15</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_vlandia_bandit_a"/><Item id="b2_bandit_0"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">man_at_arms_moussillon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">15</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_empire_warrior_padded_armor_e_2"/><Item id="b2_padded_coat_0"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">man_at_arms_moussillon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">15</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_templar_1"/><Item id="b2_templar_2"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='sergeant_at_arms_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">sergeant_at_arms_moussillon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">20</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_empire_warrior_padded_armor_e_2"/><Item id="b2_padded_coat_0"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">sergeant_at_arms_moussillon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">20</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_templar_3"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">sergeant_at_arms_moussillon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">20</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_sacoat2"/><Item id="sa_sacoat1"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='captain_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_moussillon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="b2_templar_3"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_moussillon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_sacoat3"/><Item id="b2_coat_of_plates_over_mail"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_moussillon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_coat_of_plates1_c"/><Item id="sa_coat_of_plates5_c"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_moussillon_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="sa_coat_of_plates4_c"/><Item id="sa_coat_of_plates3_c"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='mounted_sergeant_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">mounted_sergeant_moussillon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_layered_leather_tunic"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">mounted_sergeant_moussillon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_leather_scale_armor"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">mounted_sergeant_moussillon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_studded_leather_over_aketon"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='mounted_sergeant_moussillon']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_brown"/>
			<Item id="rp_horse_gold"/>
			<Item id="rp_horse_white"/>
			<Item id="rp_horse_grey"/>
			<Item id="rp_horse_darkgrey"/>
			<Item id="rp_horse_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='squire_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">squire_moussillon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_leather_scale_armor"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">squire_moussillon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Body"><Body><Item id="mp_studded_leather_over_aketon"/></Body></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">squire_moussillon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='squire_moussillon']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
  	<!--HERRIMAULTS-->
  	<xsl:template match="UnitClass[@id='herrimault_prawler_archer']">
    	<xsl:copy>
      		<xsl:apply-templates select="@*[name() != 'name' and name() != 'stats_preset']"/>
      		<xsl:attribute name="name">Rôdeur</xsl:attribute>
      		<xsl:attribute name="stats_preset">archer_human_300hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
      		<xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
                <WeaponGroup id="human_archer"/>
            </UsableWeaponGroups>
		</xsl:copy>
  	</xsl:template>
  	<xsl:template match="UnitClass[@id='herrimault_forester_archer']">
    	<xsl:copy>
      		<xsl:apply-templates select="@*[name() != 'name' and name() != 'stats_preset']"/>
      		<xsl:attribute name="name">Forestier</xsl:attribute>
      		<xsl:attribute name="stats_preset">archer_human_300hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
      		<xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
                <WeaponGroup id="human_archer"/>
            </UsableWeaponGroups>
    	</xsl:copy>
  	</xsl:template>
  	<xsl:template match="UnitClass[@id='herrimault_the_faceless_archer']">
    	<xsl:copy>
      		<xsl:apply-templates select="@*[name() != 'name' and name() != 'stats_preset']"/>
      		<xsl:attribute name="name">Sans-Visage</xsl:attribute>
      		<xsl:attribute name="stats_preset">archer_human_350hp</xsl:attribute>
            <xsl:attribute name="armament_cost">35</xsl:attribute>
      		<xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
                <WeaponGroup id="human_archer"/>
            </UsableWeaponGroups>
    	</xsl:copy>
  	</xsl:template>
  	<xsl:template match="UnitClass[@id='herrimault_prawler_infantry']"/>
  	<xsl:template match="UnitClass[@id='herrimault_forester_infantry']"/>
  	<xsl:template match="UnitClass[@id='herrimault_the_faceless_infantry']"/>
  	<!--ORDER-->
    <xsl:template match="UnitClass[@id='pilgrim']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">infantry_human_200hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='battle_pilgrim']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">infantry_human_250hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='exalted_pilgrim']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">infantry_human_250hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='brother_novice']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">infantry_human_300hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='brother_sergeant']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">infantry_human_300hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='brother_knight']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_350hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='brother_knight']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='order_questing_knight']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_400hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='order_questing_knight']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='order_commander']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_400hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='order_commander']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='chaplain']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_400hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='chaplain']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='inquisitor']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_500hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='inquisitor']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='paladin']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_500hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='paladin']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='grand_master']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_500hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='grand_master']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='grand_prior']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_500hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='grand_prior']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='brother_sergeant_lacrimore']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">infantry_human_300hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>	
    <xsl:template match="UnitClass[@id='brother_knight_lacrimore']">
        <xsl:copy>
            <xsl:apply-templates select="@*[name() != 'stats_preset']"/>
            <xsl:attribute name="stats_preset">cavalry_human_350hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <xsl:apply-templates select="node()"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="UnitClass[@id='brother_knight_lacrimore']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>	
  	<!--REGIMENTS-->
    <xsl:template match="UnitClass[@id='falcon_keeper']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">falcon_keeper</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='falcon_hunter']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">falcon_hunter</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='grand_falconeer']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">grand_falconeer</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

    <xsl:template match="UnitClass[@id='vanguard']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">vanguard</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='beastslayer']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">beastslayer</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='peacemaker']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">peacemaker</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

    <xsl:template match="UnitClass[@id='protectors_of_brienne_guard']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">protectors_of_brienne_guard</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='protectors_of_brienne_veteran']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">protectors_of_brienne_veteran</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='protectors_of_brienne_captain']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">protectors_of_brienne_captain</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

	<xsl:template match="UnitClass[@id='protectors_of_frontiere_guard']">
        <UnitClass>
			<xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
			<xsl:attribute name="id">protectors_of_frontiere_guard</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
			<xsl:attribute name="armament_cost">25</xsl:attribute>
			
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
			<UsableWeaponGroups>
				<WeaponGroup id="human"/>
			</UsableWeaponGroups>
		</UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='protectors_of_frontiere_veteran']">
        <UnitClass>
			<xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
			<xsl:attribute name="id">protectors_of_frontiere_veteran</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
			<xsl:attribute name="armament_cost">25</xsl:attribute>
			<Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
			<UsableWeaponGroups>
				<WeaponGroup id="human"/>
			</UsableWeaponGroups>
		</UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='protectors_of_frontiere_captain']">
        <UnitClass>
			<xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
			<xsl:attribute name="id">protectors_of_frontiere_captain</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
			<xsl:attribute name="armament_cost">30</xsl:attribute>
			<Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
			<UsableWeaponGroups>
				<WeaponGroup id="human"/>
			</UsableWeaponGroups>
		</UnitClass>
	</xsl:template>

    <xsl:template match="UnitClass[@id='dragonguard_guard']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dragonguard_guard</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='dragonguard_sergeant']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dragonguard_sergeant</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='dragonguard_captain']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dragonguard_captain</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

    <xsl:template match="UnitClass[@id='warden_initiate']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">warden_initiate</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='warden_veteran']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">warden_veteran</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='warden_captain']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">warden_captain</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

    <xsl:template match="UnitClass[@id='greyhelm_oathsworn']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">greyhelm_oathsworn</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='greyhelm_shieldbreaker']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">greyhelm_shieldbreaker</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='greyhelm_captain']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">greyhelm_captain</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

    <xsl:template match="UnitClass[@id='lionhelm_guard']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">lionhelm_guard</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='lionhelm_sergeant']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">lionhelm_sergeant</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='lionhelm_captain']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">lionhelm_captain</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

	<xsl:template match="UnitClass[@id='sea_guard_languille']">
        <UnitClass>
			<xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
			<xsl:attribute name="id">sea_guard_languille</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
			<xsl:attribute name="armament_cost">25</xsl:attribute>
			
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
			<UsableWeaponGroups>
				<WeaponGroup id="human"/>
			</UsableWeaponGroups>
		</UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='sentinal_languille']">
        <UnitClass>
			<xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
			<xsl:attribute name="id">sentinal_languille</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
			<xsl:attribute name="armament_cost">25</xsl:attribute>
			<Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
			<UsableWeaponGroups>
				<WeaponGroup id="human"/>
			</UsableWeaponGroups>
		</UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='stormhelm_languille']">
        <UnitClass>
			<xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
			<xsl:attribute name="id">stormhelm_languille</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
			<xsl:attribute name="armament_cost">30</xsl:attribute>
			<Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
			<UsableWeaponGroups>
				<WeaponGroup id="human"/>
			</UsableWeaponGroups>
		</UnitClass>
	</xsl:template>

    <xsl:template match="UnitClass[@id='armiger_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armiger_moussillon</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='graveguard_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">graveguard_moussillon</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='senechal_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">senechal_moussillon</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

    <xsl:template match="UnitClass[@id='armiger_castagne']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armiger_castagne</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='graveguard_castagne']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">graveguard_castagne</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='senechal_castagne']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">senechal_castagne</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>

    <xsl:template match="UnitClass[@id='hunter_of_arden']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hunter_of_arden</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='hunter_of_arden']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_brown"/>
			<Item id="rp_horse_gold"/>
			<Item id="rp_horse_white"/>
			<Item id="rp_horse_grey"/>
			<Item id="rp_horse_darkgrey"/>
			<Item id="rp_horse_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='sergeant_of_the_hunt']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">sergeant_of_the_hunt</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">25</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='sergeant_of_the_hunt']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_brown"/>
			<Item id="rp_horse_gold"/>
			<Item id="rp_horse_white"/>
			<Item id="rp_horse_grey"/>
			<Item id="rp_horse_darkgrey"/>
			<Item id="rp_horse_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='captain_of_the_white_boar']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">captain_of_the_white_boar</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">infantry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">30</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='captain_of_the_white_boar']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_brown"/>
			<Item id="rp_horse_gold"/>
			<Item id="rp_horse_white"/>
			<Item id="rp_horse_grey"/>
			<Item id="rp_horse_darkgrey"/>
			<Item id="rp_horse_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
  	<!--KNIGHTS-->
  	<!--BARONS AND ABOVE-->
    <xsl:template match="UnitClass[@id='louen_leoncoeur']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">louen_leoncoeur_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">louen_leoncoeur_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">louen_leoncoeur_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">louen_leoncoeur_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='louen_leoncoeur']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='huebald_de_gasconnie']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">huebald_de_gasconnie_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">huebald_de_gasconnie_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">huebald_de_gasconnie_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">huebald_de_gasconnie_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='huebald_de_gasconnie']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='armand_d_aquitanie']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armand_d_aquitanie_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armand_d_aquitanie_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armand_d_aquitanie_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">armand_d_aquitanie_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='armand_d_aquitanie']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='malory_de_moussillon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">malory_de_moussillon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">malory_de_moussillon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">malory_de_moussillon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">malory_de_moussillon_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='malory_de_moussillon']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
	<xsl:template match="UnitClass[@id='vampire_malory_de_moussillon']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vampire_malory_de_moussillon_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">70</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vampire_malory_de_moussillon_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">70</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vampire_malory_de_moussillon_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">70</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vampire_malory_de_moussillon_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">70</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='vampire_malory_de_moussillon']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_undead"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
    <xsl:template match="UnitClass[@id='folcard_de_montfort']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">folcard_de_montfort_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">folcard_de_montfort_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">folcard_de_montfort_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">folcard_de_montfort_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='folcard_de_montfort']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='cassyon_de_parravon']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">cassyon_de_parravon_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">cassyon_de_parravon_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">cassyon_de_parravon_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">cassyon_de_parravon_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='cassyon_de_parravon']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='dangorn_de_castagne']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dangorn_de_castagne_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dangorn_de_castagne_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dangorn_de_castagne_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dangorn_de_castagne_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">70</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='dangorn_de_castagne']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
  	<!--KNIGHTS OF THE REALM-->
	<xsl:template match="UnitClass[@id='blood_dragon']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_dragon_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_dragon_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_dragon_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_dragon_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='blood_dragon']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_undead"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
    <xsl:template match="UnitClass[@id='theodoric_de_brionne']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theodoric_de_brionne_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theodoric_de_brionne_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theodoric_de_brionne_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theodoric_de_brionne_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='theodoric_de_brionne']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='alaron_de_frontiere']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">alaron_de_frontiere_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">alaron_de_frontiere_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">alaron_de_frontiere_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">alaron_de_frontiere_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='alaron_de_frontiere']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='hagen_de_gisoreux']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hagen_de_gisoreux_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hagen_de_gisoreux_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hagen_de_gisoreux_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hagen_de_gisoreux_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='hagen_de_gisoreux']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='seigneur_de_labour']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">seigneur_de_labour_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">seigneur_de_labour_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">seigneur_de_labour_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">seigneur_de_labour_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='seigneur_de_labour']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='theomer_de_bagnac']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theomer_de_bagnac_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theomer_de_bagnac_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theomer_de_bagnac_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theomer_de_bagnac_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='theomer_de_bagnac']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='janduia_de_turin']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">janduia_de_turin_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">janduia_de_turin_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">janduia_de_turin_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">janduia_de_turin_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='janduia_de_turin']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='hildebrand_de_mortenel']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hildebrand_de_mortenel_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hildebrand_de_mortenel_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hildebrand_de_mortenel_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hildebrand_de_mortenel_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='hildebrand_de_mortenel']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='chilfroy_d_artenois']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">chilfroy_d_artenois_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">chilfroy_d_artenois_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">chilfroy_d_artenois_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">chilfroy_d_artenois_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='chilfroy_d_artenois']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='roland_le_marechal']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">roland_le_marechal_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">roland_le_marechal_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">roland_le_marechal_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">roland_le_marechal_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='roland_le_marechal']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='dreu_de_maulievre']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dreu_de_maulievre_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dreu_de_maulievre_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dreu_de_maulievre_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">dreu_de_maulievre_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='dreu_de_maulievre']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='taubert_de_l_anguille']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">taubert_de_l_anguille_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">taubert_de_l_anguille_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">taubert_de_l_anguille_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">taubert_de_l_anguille_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='taubert_de_l_anguille']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='bohemond_de_bastogne']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bohemond_de_bastogne_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bohemond_de_bastogne_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bohemond_de_bastogne_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bohemond_de_bastogne_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='bohemond_de_bastogne']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='eustache_de_grismerie']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">eustache_de_grismerie_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">eustache_de_grismerie_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">eustache_de_grismerie_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">eustache_de_grismerie_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">50</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='eustache_de_grismerie']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
	<xsl:template match="UnitClass[@id='laudethaire_de_sanglac']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">laudethaire_de_sanglac_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">laudethaire_de_sanglac_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">laudethaire_de_sanglac_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">laudethaire_de_sanglac_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='laudethaire_de_sanglac']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='anara_de_garamont']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">anara_de_garamont_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">anara_de_garamont_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">anara_de_garamont_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">anara_de_garamont_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">50</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='anara_de_garamont']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
  	<!--KNIGHTS ERRANT-->
	<xsl:template match="UnitClass[@id='blood_knight']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_knight_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_knight_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_knight_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">blood_knight_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='blood_knight']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_undead"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
    <xsl:template match="UnitClass[@id='bertelis_de_garamont']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bertelis_de_garamont_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bertelis_de_garamont_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bertelis_de_garamont_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">bertelis_de_garamont_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='bertelis_de_garamont']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='hercule_de_grimeux']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hercule_de_grimeux_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hercule_de_grimeux_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hercule_de_grimeux_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">hercule_de_grimeux_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='hercule_de_grimeux']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='harland_d_espee']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">harland_d_espee_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">harland_d_espee_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">harland_d_espee_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">harland_d_espee_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='harland_d_espee']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='jones_de_ploucauges']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">jones_de_ploucauges_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">jones_de_ploucauges_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">jones_de_ploucauges_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">jones_de_ploucauges_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='jones_de_ploucauges']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='aucassin_de_hane']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">aucassin_de_hane_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">aucassin_de_hane_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">aucassin_de_hane_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">aucassin_de_hane_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='aucassin_de_hane']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='reolus_de_muret']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">reolus_de_muret_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">reolus_de_muret_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">reolus_de_muret_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">reolus_de_muret_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='reolus_de_muret']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='artur_de_crefieu']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">artur_de_crefieu_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">artur_de_crefieu_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">artur_de_crefieu_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">artur_de_crefieu_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='artur_de_crefieu']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='corbus_de_grunere']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">corbus_de_grunere_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">corbus_de_grunere_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">corbus_de_grunere_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">corbus_de_grunere_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='corbus_de_grunere']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='luidolphe_de_geste']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">luidolphe_de_geste_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">luidolphe_de_geste_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">luidolphe_de_geste_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">luidolphe_de_geste_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='luidolphe_de_geste']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='gudule_de_gaudaron']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">gudule_de_gaudaron_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">gudule_de_gaudaron_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">gudule_de_gaudaron_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">gudule_de_gaudaron_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='gudule_de_gaudaron']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
    <xsl:template match="UnitClass[@id='theudis_d_embrun']">
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theudis_d_embrun_light</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theudis_d_embrun_medium</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theudis_d_embrun_heavy</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
        <UnitClass>
            <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
            <xsl:attribute name="id">theudis_d_embrun_elite</xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
            <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
            <xsl:attribute name="armament_cost">45</xsl:attribute>
            <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
            <xsl:apply-templates select="node()[not(self::Cost)]"/>
            <UsableWeaponGroups>
                <WeaponGroup id="human"/>
            </UsableWeaponGroups>
        </UnitClass>
    </xsl:template>
    <xsl:template match="UnitClass[@id='theudis_d_embrun']/Equipment/Horse">
        <Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
        </Horse>
    </xsl:template>
	<xsl:template match="UnitClass[@id='prithard_de_montmaur']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">prithard_de_montmaur_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">prithard_de_montmaur_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">prithard_de_montmaur_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">prithard_de_montmaur_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='prithard_de_montmaur']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='milone_de_ferignac']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">milone_de_ferignac_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">milone_de_ferignac_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">milone_de_ferignac_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">milone_de_ferignac_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='milone_de_ferignac']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='vassili_de_tyffoges']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vassili_de_tyffoges_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vassili_de_tyffoges_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vassili_de_tyffoges_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">vassili_de_tyffoges_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='vassili_de_tyffoges']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='wilguric_de_tharravil']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">wilguric_de_tharravil_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">wilguric_de_tharravil_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">wilguric_de_tharravil_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">wilguric_de_tharravil_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='wilguric_de_tharravil']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='leuthere_de_cuileux']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">leuthere_de_cuileux_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">leuthere_de_cuileux_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">leuthere_de_cuileux_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">leuthere_de_cuileux_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='leuthere_de_cuileux']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='maraulf_de_gevaude']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">maraulf_de_gevaude_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">maraulf_de_gevaude_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">maraulf_de_gevaude_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">maraulf_de_gevaude_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='maraulf_de_gevaude']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='montglaive_des_roches']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">montglaive_des_roches_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">montglaive_des_roches_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">montglaive_des_roches_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">montglaive_des_roches_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='montglaive_des_roches']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='haydon_de_soude']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">haydon_de_soude_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">haydon_de_soude_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">haydon_de_soude_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">haydon_de_soude_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='haydon_de_soude']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
	<xsl:template match="UnitClass[@id='theutgard_de_renesse']">
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">theutgard_de_renesse_light</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Light)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_150hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="null"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">theutgard_de_renesse_medium</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Medium)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_180hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="10"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_coif_2"/><Item id="b3_squire_coif_3"/></Head></xsl:when><xsl:when test="self::Cape"><Cape><xsl:apply-templates select="@*"/><xsl:apply-templates select="Item[not(starts-with(@id,'b3_crest_'))]"/><xsl:if test="not(Item[not(starts-with(@id,'b3_crest_'))])"><Item id="null"/></xsl:if></Cape></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">theutgard_de_renesse_heavy</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Heavy)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_210hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="25"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:for-each select="node()[not(self::Cost)]"><xsl:choose><xsl:when test="self::Equipment"><Equipment><xsl:apply-templates select="@*"/><xsl:for-each select="node()"><xsl:choose><xsl:when test="self::Head"><Head><Item id="b3_squire_helmet_colored_1"/><Item id="b3_squire_helmet_colored_2"/></Head></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each></Equipment></xsl:when><xsl:otherwise><xsl:apply-templates select="."/></xsl:otherwise></xsl:choose></xsl:for-each>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	    <UnitClass>
	        <xsl:apply-templates select="@*[name() != 'stats_preset' and name() != 'id' and name() != 'name']"/>
	        <xsl:attribute name="id">theutgard_de_renesse_elite</xsl:attribute>
	        <xsl:attribute name="name"><xsl:value-of select="@name"/> (Elite)</xsl:attribute>
	        <xsl:attribute name="stats_preset">cavalry_human_240hp</xsl:attribute>
	        <xsl:attribute name="armament_cost">45</xsl:attribute>
	        <Cost><Resource id="armaments" amount="45"/><Resource id="warhorses" amount="1"/></Cost>
	        <xsl:apply-templates select="node()[not(self::Cost)]"/>
	        <UsableWeaponGroups>
	            <WeaponGroup id="human"/>
	        </UsableWeaponGroups>
	    </UnitClass>
	</xsl:template>
	<xsl:template match="UnitClass[@id='theutgard_de_renesse']/Equipment/Horse">
		<Horse>
			<Item id="rp_horse_heavy_brown"/>
			<Item id="rp_horse_heavy_gold"/>
			<Item id="rp_horse_heavy_white"/>
			<Item id="rp_horse_heavy_grey"/>
			<Item id="rp_horse_heavy_darkgrey"/>
			<Item id="rp_horse_heavy_black"/>
			<Item id="null" disable_group="HorseHarness" disable_randomize="true"/>
		</Horse>
	</xsl:template>
    <!--HELMET LISTS (RP only)-->
    <xsl:template match="UnitClass[@id='man_at_arms']/Equipment/Head">
        <Head>
            <Item id="b2_flattop_helmet_0"/>
            <Item id="b2_flattop_helmet_1"/>
            <Item id="b2_kettle_helmet_0"/>
            <Item id="b2_kettle_helmet_1"/>
            <Item id="b2_kettle_helmet_2"/>
            <Item id="b2_kettle_helmet_3"/>
            <Item id="b2_kettle_helmet_4"/>
            <Item id="b2_kettle_helmet_5"/>
            <Item id="b2_kettle_0_cap"/>
            <Item id="b2_kettle_1_cap"/>
            <Item id="b2_kettle_2_cap"/>
        </Head>
    </xsl:template>
    <xsl:template match="UnitClass[@id='man_at_arms_moussillon']/Equipment/Head">
        <Head>
            <Item id="b2_flattop_helmet_0"/>
            <Item id="b2_flattop_helmet_1"/>
            <Item id="b2_kettle_helmet_0"/>
            <Item id="b2_kettle_helmet_1"/>
            <Item id="b2_kettle_helmet_2"/>
            <Item id="b2_kettle_helmet_3"/>
            <Item id="b2_kettle_helmet_4"/>
            <Item id="b2_kettle_helmet_5"/>
            <Item id="b2_kettle_0_cap"/>
            <Item id="b2_kettle_1_cap"/>
            <Item id="b2_kettle_2_cap"/>
        </Head>
    </xsl:template>
    <xsl:template match="UnitClass[@id='sergeant_at_arms']/Equipment/Head">
        <Head>
            <Item id="b3_sergeant_noflag_kettle_helmet_painted" disable_randomize="true"/>
            <Item id="b3_sergeant_noflag_flattop_helmet_painted" disable_randomize="true"/>
            <Item id="b3_dizinier_kettle" disable_randomize="true"/>
            <Item id="b3_dizinier_kettle_painted" disable_randomize="true"/>
            <Item id="b3_dizinier_flattop" disable_randomize="true"/>
            <Item id="b3_dizinier_flattop_painted" disable_randomize="true"/>
        </Head>
    </xsl:template>
    <xsl:template match="UnitClass[@id='sergeant_at_arms_moussillon']/Equipment/Head">
        <Head>
            <Item id="b3_sergeant_noflag_kettle_helmet_painted" disable_randomize="true"/>
            <Item id="b3_sergeant_noflag_flattop_helmet_painted" disable_randomize="true"/>
            <Item id="b3_dizinier_kettle" disable_randomize="true"/>
            <Item id="b3_dizinier_kettle_painted" disable_randomize="true"/>
            <Item id="b3_dizinier_flattop" disable_randomize="true"/>
            <Item id="b3_dizinier_flattop_painted" disable_randomize="true"/>
        </Head>
    </xsl:template>
    <xsl:template match="UnitClass[@id='captain']/Equipment/Head">
        <Head>
            <Item id="sa_vlandian_helm_with_faceplate"/>
            <Item id="sa_vlandian_helm_with_faceplate_painted"/>
            <Item id="sa_vlandian_helm_with_faceplate_brass"/>
            <Item id="sa_fluted_helm_with_faceplate"/>
            <Item id="b2_faceplate_mail"/>
        </Head>
    </xsl:template>
    <xsl:template match="UnitClass[@id='captain_moussillon']/Equipment/Head">
        <Head>
            <Item id="sa_vlandian_helm_with_faceplate"/>
            <Item id="sa_vlandian_helm_with_faceplate_painted"/>
            <Item id="sa_vlandian_helm_with_faceplate_brass"/>
            <Item id="sa_fluted_helm_with_faceplate"/>
            <Item id="b2_faceplate_mail"/>
        </Head>
    </xsl:template>
    <xsl:template match="UnitClass[@id='mounted_sergeant']/Equipment/Head">
        <Head>
            <Item id="b2_norman_helmet_0"/>
            <Item id="b2_norman_helmet_1"/>
        </Head>
    </xsl:template>
    <xsl:template match="UnitClass[@id='mounted_sergeant_moussillon']/Equipment/Head">
        <Head>
            <Item id="b2_norman_helmet_0"/>
            <Item id="b2_norman_helmet_1"/>
        </Head>
    </xsl:template>
</xsl:stylesheet>