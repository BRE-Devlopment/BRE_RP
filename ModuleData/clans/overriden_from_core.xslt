<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  	<xsl:template match="@*|node()">
    	<xsl:copy>
      		<xsl:apply-templates select="@*|node()"/>
    	</xsl:copy>
  	</xsl:template>
  	<xsl:template match="UnitClass[@id='herrimault_prawler_infantry']"/>
  	<xsl:template match="UnitClass[@id='herrimault_forester_infantry']"/>
  	<xsl:template match="UnitClass[@id='herrimault_the_faceless_infantry']"/>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='armed_peasant']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armed_peasant_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armed_peasant_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armed_peasant_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='armed_peasant_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armed_peasant_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armed_peasant_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armed_peasant_moussillon_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='man_at_arms']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">man_at_arms_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">man_at_arms_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">man_at_arms_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='man_at_arms_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">man_at_arms_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">man_at_arms_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">man_at_arms_moussillon_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='sergeant_at_arms']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">sergeant_at_arms_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">sergeant_at_arms_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">sergeant_at_arms_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='sergeant_at_arms_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">sergeant_at_arms_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">sergeant_at_arms_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">sergeant_at_arms_moussillon_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='mounted_sergeant']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">mounted_sergeant_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">mounted_sergeant_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">mounted_sergeant_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='mounted_sergeant_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">mounted_sergeant_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">mounted_sergeant_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">mounted_sergeant_moussillon_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='squire']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">squire_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">squire_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">squire_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='squire_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">squire_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">squire_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">squire_moussillon_heavy</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='captain']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='captain_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_moussillon_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">captain_moussillon_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<!--KNIGHTS: 4 tiers-->
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='louen_leoncoeur']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">louen_leoncoeur_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">louen_leoncoeur_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">louen_leoncoeur_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">louen_leoncoeur_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='huebald_de_gasconnie']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">huebald_de_gasconnie_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">huebald_de_gasconnie_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">huebald_de_gasconnie_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">huebald_de_gasconnie_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='armand_d_aquitanie']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armand_d_aquitanie_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armand_d_aquitanie_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armand_d_aquitanie_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">armand_d_aquitanie_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='malory_de_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">malory_de_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">malory_de_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">malory_de_moussillon_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">malory_de_moussillon_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='vampire_malory_de_moussillon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vampire_malory_de_moussillon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vampire_malory_de_moussillon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vampire_malory_de_moussillon_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vampire_malory_de_moussillon_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='folcard_de_montfort']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">folcard_de_montfort_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">folcard_de_montfort_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">folcard_de_montfort_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">folcard_de_montfort_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='cassyon_de_parravon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">cassyon_de_parravon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">cassyon_de_parravon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">cassyon_de_parravon_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">cassyon_de_parravon_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='dangorn_de_castagne']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dangorn_de_castagne_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dangorn_de_castagne_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dangorn_de_castagne_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dangorn_de_castagne_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='blood_dragon']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_dragon_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_dragon_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_dragon_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_dragon_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='theodoric_de_brionne']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theodoric_de_brionne_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theodoric_de_brionne_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theodoric_de_brionne_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theodoric_de_brionne_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='alaron_de_frontiere']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">alaron_de_frontiere_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">alaron_de_frontiere_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">alaron_de_frontiere_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">alaron_de_frontiere_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='hagen_de_gisoreux']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hagen_de_gisoreux_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hagen_de_gisoreux_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hagen_de_gisoreux_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hagen_de_gisoreux_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='seigneur_de_labour']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">seigneur_de_labour_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">seigneur_de_labour_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">seigneur_de_labour_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">seigneur_de_labour_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='theomer_de_bagnac']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theomer_de_bagnac_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theomer_de_bagnac_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theomer_de_bagnac_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theomer_de_bagnac_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='janduia_de_turin']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">janduia_de_turin_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">janduia_de_turin_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">janduia_de_turin_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">janduia_de_turin_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='hildebrand_de_mortenel']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hildebrand_de_mortenel_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hildebrand_de_mortenel_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hildebrand_de_mortenel_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hildebrand_de_mortenel_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='chilfroy_d_artenois']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">chilfroy_d_artenois_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">chilfroy_d_artenois_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">chilfroy_d_artenois_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">chilfroy_d_artenois_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='roland_le_marechal']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">roland_le_marechal_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">roland_le_marechal_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">roland_le_marechal_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">roland_le_marechal_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='dreu_de_maulievre']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dreu_de_maulievre_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dreu_de_maulievre_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dreu_de_maulievre_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">dreu_de_maulievre_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='taubert_de_l_anguille']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">taubert_de_l_anguille_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">taubert_de_l_anguille_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">taubert_de_l_anguille_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">taubert_de_l_anguille_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='bohemond_de_bastogne']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bohemond_de_bastogne_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bohemond_de_bastogne_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bohemond_de_bastogne_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bohemond_de_bastogne_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='eustache_de_grismerie']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">eustache_de_grismerie_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">eustache_de_grismerie_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">eustache_de_grismerie_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">eustache_de_grismerie_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='laudethaire_de_sanglac']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">laudethaire_de_sanglac_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">laudethaire_de_sanglac_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">laudethaire_de_sanglac_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">laudethaire_de_sanglac_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='anara_de_garamont']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">anara_de_garamont_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">anara_de_garamont_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">anara_de_garamont_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">anara_de_garamont_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='blood_knight']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_knight_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_knight_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_knight_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">blood_knight_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='bertelis_de_garamont']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bertelis_de_garamont_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bertelis_de_garamont_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bertelis_de_garamont_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">bertelis_de_garamont_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='hercule_de_grimeux']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hercule_de_grimeux_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hercule_de_grimeux_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hercule_de_grimeux_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">hercule_de_grimeux_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='harland_d_espee']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">harland_d_espee_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">harland_d_espee_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">harland_d_espee_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">harland_d_espee_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='jones_de_ploucauges']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">jones_de_ploucauges_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">jones_de_ploucauges_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">jones_de_ploucauges_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">jones_de_ploucauges_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='aucassin_de_hane']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">aucassin_de_hane_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">aucassin_de_hane_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">aucassin_de_hane_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">aucassin_de_hane_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='reolus_de_muret']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">reolus_de_muret_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">reolus_de_muret_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">reolus_de_muret_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">reolus_de_muret_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='artur_de_crefieu']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">artur_de_crefieu_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">artur_de_crefieu_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">artur_de_crefieu_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">artur_de_crefieu_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='corbus_de_grunere']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">corbus_de_grunere_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">corbus_de_grunere_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">corbus_de_grunere_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">corbus_de_grunere_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='luidolphe_de_geste']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">luidolphe_de_geste_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">luidolphe_de_geste_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">luidolphe_de_geste_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">luidolphe_de_geste_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='gudule_de_gaudaron']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">gudule_de_gaudaron_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">gudule_de_gaudaron_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">gudule_de_gaudaron_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">gudule_de_gaudaron_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='theudis_d_embrun']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theudis_d_embrun_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theudis_d_embrun_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theudis_d_embrun_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theudis_d_embrun_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='prithard_de_montmaur']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">prithard_de_montmaur_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">prithard_de_montmaur_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">prithard_de_montmaur_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">prithard_de_montmaur_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='milone_de_ferignac']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">milone_de_ferignac_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">milone_de_ferignac_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">milone_de_ferignac_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">milone_de_ferignac_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='vassili_de_tyffoges']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vassili_de_tyffoges_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vassili_de_tyffoges_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vassili_de_tyffoges_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">vassili_de_tyffoges_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='wilguric_de_tharravil']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">wilguric_de_tharravil_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">wilguric_de_tharravil_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">wilguric_de_tharravil_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">wilguric_de_tharravil_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='leuthere_de_cuileux']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">leuthere_de_cuileux_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">leuthere_de_cuileux_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">leuthere_de_cuileux_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">leuthere_de_cuileux_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='maraulf_de_gevaude']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">maraulf_de_gevaude_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">maraulf_de_gevaude_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">maraulf_de_gevaude_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">maraulf_de_gevaude_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='montglaive_des_roches']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">montglaive_des_roches_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">montglaive_des_roches_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">montglaive_des_roches_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">montglaive_des_roches_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='haydon_de_soude']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">haydon_de_soude_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">haydon_de_soude_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">haydon_de_soude_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">haydon_de_soude_elite</xsl:attribute></UnitClass>
	</xsl:template>
	<xsl:template match="Clan/UnitClasses/UnitClass[@id='theutgard_de_renesse']">
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theutgard_de_renesse_light</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theutgard_de_renesse_medium</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theutgard_de_renesse_heavy</xsl:attribute></UnitClass>
		<UnitClass><xsl:apply-templates select="@*[name() != 'id']"/><xsl:attribute name="id">theutgard_de_renesse_elite</xsl:attribute></UnitClass>
	</xsl:template>
</xsl:stylesheet>