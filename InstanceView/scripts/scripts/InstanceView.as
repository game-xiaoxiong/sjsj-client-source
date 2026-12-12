package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class InstanceView extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function InstanceView()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_PK3v3_Start_Hint"] = getDefinitionByName("Fla_PK3v3_Start_Hint") as Class;
         this.resourceDic["SJ_Instance_FollowView"] = getDefinitionByName("SJ_Instance_FollowView") as Class;
         this.resourceDic["SJ_Instance_FollowView_Race"] = getDefinitionByName("SJ_Instance_FollowView_Race") as Class;
         this.resourceDic["SJ_Instance_FollowView_Normal"] = getDefinitionByName("SJ_Instance_FollowView_Normal") as Class;
         this.resourceDic["Fla_OrbmentSkill_Right_Mc"] = getDefinitionByName("Fla_OrbmentSkill_Right_Mc") as Class;
         this.resourceDic["Fla_OrbmentSkill_Left_Mc"] = getDefinitionByName("Fla_OrbmentSkill_Left_Mc") as Class;
         this.resourceDic["Fla_CompeteCount_mc"] = getDefinitionByName("Fla_CompeteCount_mc") as Class;
         this.resourceDic["SJ_KO_ANIMATION"] = getDefinitionByName("SJ_KO_ANIMATION") as Class;
         this.resourceDic["SJ_KILL_ONE_ANIMATION"] = getDefinitionByName("SJ_KILL_ONE_ANIMATION") as Class;
         this.resourceDic["Fla_CompeteTimer_mc"] = getDefinitionByName("Fla_CompeteTimer_mc") as Class;
         this.resourceDic["SJ_ShortCutView"] = getDefinitionByName("SJ_ShortCutView") as Class;
         this.resourceDic["InstanceView_AudienceList_Mc"] = getDefinitionByName("InstanceView_AudienceList_Mc") as Class;
         this.resourceDic["Fla_CountryFlag_mc"] = getDefinitionByName("Fla_CountryFlag_mc") as Class;
         this.resourceDic["Fla_CountryFlagRight_mc"] = getDefinitionByName("Fla_CountryFlagRight_mc") as Class;
         this.resourceDic["SJ_PK3v3_PlayerInfo_Mc"] = getDefinitionByName("SJ_PK3v3_PlayerInfo_Mc") as Class;
         this.resourceDic["Fla_CompeteCount_mc_2v2"] = getDefinitionByName("Fla_CompeteCount_mc_2v2") as Class;
         this.resourceDic["SJ_PKView_Dan"] = getDefinitionByName("SJ_PKView_Dan") as Class;
         this.resourceDic["Fla_OrbmentSkill_New_Mc"] = getDefinitionByName("Fla_OrbmentSkill_New_Mc") as Class;
         this.resourceDic["Fla_TDFirstWave_Mc"] = getDefinitionByName("Fla_TDFirstWave_Mc") as Class;
         this.resourceDic["Fla_TDLastWave_Mc"] = getDefinitionByName("Fla_TDLastWave_Mc") as Class;
         this.resourceDic["SJ_PassRoomMate_Mc"] = getDefinitionByName("SJ_PassRoomMate_Mc") as Class;
         this.resourceDic["SJ_ChangeSoul_MC"] = getDefinitionByName("SJ_ChangeSoul_MC") as Class;
         this.resourceDic["SJ_WarSoul_MC"] = getDefinitionByName("SJ_WarSoul_MC") as Class;
         this.resourceDic["SJ_Instance_Parkour"] = getDefinitionByName("SJ_Instance_Parkour") as Class;
         this.resourceDic["InstanceView_AudienceListItem_Mc"] = getDefinitionByName("InstanceView_AudienceListItem_Mc") as Class;
         this.resourceDic["SJ_PKView_Traveler"] = getDefinitionByName("SJ_PKView_Traveler") as Class;
         this.resourceDic["SJ_PKView_Peerless"] = getDefinitionByName("SJ_PKView_Peerless") as Class;
         this.resourceDic["SJ_PKView_Peerless_Pass"] = getDefinitionByName("SJ_PKView_Peerless_Pass") as Class;
         this.resourceDic["SJ_Instance_Parkour_Progress"] = getDefinitionByName("SJ_Instance_Parkour_Progress") as Class;
         this.resourceDic["fla_ mcAnger"] = getDefinitionByName("fla_ mcAnger") as Class;
         this.resourceDic["Fla_Protect_Mc"] = getDefinitionByName("Fla_Protect_Mc") as Class;
         this.resourceDic["Fla_Dangerous_Mc"] = getDefinitionByName("Fla_Dangerous_Mc") as Class;
         this.resourceDic["Fla_RestTime_Mc"] = getDefinitionByName("Fla_RestTime_Mc") as Class;
         this.resourceDic["Fla_PassFail_Mc"] = getDefinitionByName("Fla_PassFail_Mc") as Class;
         this.resourceDic["Fla_MonsterReach_Mc"] = getDefinitionByName("Fla_MonsterReach_Mc") as Class;
         this.resourceDic["InstanceView_SportGameChibi"] = getDefinitionByName("InstanceView_SportGameChibi") as Class;
         this.resourceDic["SJ_InstanceView_Chain"] = getDefinitionByName("SJ_InstanceView_Chain") as Class;
         this.resourceDic["SoulTalk_Animation_Right_Mc"] = getDefinitionByName("SoulTalk_Animation_Right_Mc") as Class;
         this.resourceDic["SoulTalk_Animation_Left_Mc"] = getDefinitionByName("SoulTalk_Animation_Left_Mc") as Class;
         this.resourceDic["SJ_InstanceView_Arrow"] = getDefinitionByName("SJ_InstanceView_Arrow") as Class;
         this.resourceDic["Fla_OrbmentSKillAnimation_Mc"] = getDefinitionByName("Fla_OrbmentSKillAnimation_Mc") as Class;
         this.resourceDic["Fla_OrbmentSKillAnimationRight_Mc"] = getDefinitionByName("Fla_OrbmentSKillAnimationRight_Mc") as Class;
         this.resourceDic["InstanceView_ChooseCount_mc"] = getDefinitionByName("InstanceView_ChooseCount_mc") as Class;
         this.resourceDic["InstanceView_RankView_Mc"] = getDefinitionByName("InstanceView_RankView_Mc") as Class;
         this.resourceDic["InstanceView_CollectProgress_Mc"] = getDefinitionByName("InstanceView_CollectProgress_Mc") as Class;
         this.resourceDic["SJ_Instance_BossHP_Red"] = getDefinitionByName("SJ_Instance_BossHP_Red") as Class;
         this.resourceDic["SJ_Instance_BossHP_Yellow"] = getDefinitionByName("SJ_Instance_BossHP_Yellow") as Class;
         this.resourceDic["SJ_Instance_BossHP_Blue"] = getDefinitionByName("SJ_Instance_BossHP_Blue") as Class;
         this.resourceDic["SJ_Instance_BossHP_Frame"] = getDefinitionByName("SJ_Instance_BossHP_Frame") as Class;
         this.resourceDic["SJ_Instance_BossHP_Purple"] = getDefinitionByName("SJ_Instance_BossHP_Purple") as Class;
         this.resourceDic["SJ_PKView_HpProgressBar"] = getDefinitionByName("SJ_PKView_HpProgressBar") as Class;
         this.resourceDic["SJ_Instance_Damage_Second"] = getDefinitionByName("SJ_Instance_Damage_Second") as Class;
         this.resourceDic["SJ_Instance_Damage_Third"] = getDefinitionByName("SJ_Instance_Damage_Third") as Class;
         this.resourceDic["SJ_Instance_Damage_Forth"] = getDefinitionByName("SJ_Instance_Damage_Forth") as Class;
         this.resourceDic["SJ_Instance_Damage_First"] = getDefinitionByName("SJ_Instance_Damage_First") as Class;
         this.resourceDic["SJ_PK3v3_ProfileFrame"] = getDefinitionByName("SJ_PK3v3_ProfileFrame") as Class;
         this.resourceDic["SJ_PK3v3_HpProgressBar"] = getDefinitionByName("SJ_PK3v3_HpProgressBar") as Class;
         this.resourceDic["SJ_Instance_Monster_NameArea"] = getDefinitionByName("SJ_Instance_Monster_NameArea") as Class;
         this.resourceDic["SJ_PKView_MpGrid"] = getDefinitionByName("SJ_PKView_MpGrid") as Class;
         this.resourceDic["SJ_PKView_MpProgressBar"] = getDefinitionByName("SJ_PKView_MpProgressBar") as Class;
         this.resourceDic["SJ_PKView_HPTweenEff"] = getDefinitionByName("SJ_PKView_HPTweenEff") as Class;
         this.resourceDic["SJ_PKView_MySelf"] = getDefinitionByName("SJ_PKView_MySelf") as Class;
         this.resourceDic["SJ_PKView_AvatarBezel_Big"] = getDefinitionByName("SJ_PKView_AvatarBezel_Big") as Class;
         this.resourceDic["SJ_PKView_ProfileFrame_Big"] = getDefinitionByName("SJ_PKView_ProfileFrame_Big") as Class;
         this.resourceDic["SJ_PKView_MpGrid_Big"] = getDefinitionByName("SJ_PKView_MpGrid_Big") as Class;
         this.resourceDic["SJ_PKView_MpProgressBar_Big"] = getDefinitionByName("SJ_PKView_MpProgressBar_Big") as Class;
         this.resourceDic["SJ_PKView_ApGrid_Big"] = getDefinitionByName("SJ_PKView_ApGrid_Big") as Class;
         this.resourceDic["SJ_PKView_ApProgressBar_Big"] = getDefinitionByName("SJ_PKView_ApProgressBar_Big") as Class;
         this.resourceDic["SJ_PKView_HpProgressBar_Big"] = getDefinitionByName("SJ_PKView_HpProgressBar_Big") as Class;
         this.resourceDic["SJ_Instance_MeHpMp_FRAME"] = getDefinitionByName("SJ_Instance_MeHpMp_FRAME") as Class;
         this.resourceDic["SJ_Instance_MeHp"] = getDefinitionByName("SJ_Instance_MeHp") as Class;
         this.resourceDic["InstanceView_Quick17"] = getDefinitionByName("InstanceView_Quick17") as Class;
         this.resourceDic["InstanceView_Quick18"] = getDefinitionByName("InstanceView_Quick18") as Class;
         this.resourceDic["SJ_Instance_MeMp"] = getDefinitionByName("SJ_Instance_MeMp") as Class;
         this.resourceDic["SJ_PKView_ApGrid"] = getDefinitionByName("SJ_PKView_ApGrid") as Class;
         this.resourceDic["SJ_PKView_ApProgressBar"] = getDefinitionByName("SJ_PKView_ApProgressBar") as Class;
         this.resourceDic["SJ_PKView_ProfileFrame"] = getDefinitionByName("SJ_PKView_ProfileFrame") as Class;
         this.resourceDic["SJ_PKView_AvatarBezel_Small"] = getDefinitionByName("SJ_PKView_AvatarBezel_Small") as Class;
         this.resourceDic["SJ_Instance_MonsterHP_Red"] = getDefinitionByName("SJ_Instance_MonsterHP_Red") as Class;
         this.resourceDic["SJ_Instance_MonsterHP_Yellow"] = getDefinitionByName("SJ_Instance_MonsterHP_Yellow") as Class;
         this.resourceDic["SJ_Instance_MonsterHP_Blue"] = getDefinitionByName("SJ_Instance_MonsterHP_Blue") as Class;
         this.resourceDic["SJ_Instance_MonsterHP_Frame"] = getDefinitionByName("SJ_Instance_MonsterHP_Frame") as Class;
         this.resourceDic["SJ_Instance_MonsterHP_Purple"] = getDefinitionByName("SJ_Instance_MonsterHP_Purple") as Class;
         this.resourceDic["SJ_PKView_ProfileFrame_Small"] = getDefinitionByName("SJ_PKView_ProfileFrame_Small") as Class;
         this.resourceDic["SJ_PKView_MpGrid_Small"] = getDefinitionByName("SJ_PKView_MpGrid_Small") as Class;
         this.resourceDic["SJ_PKView_MpProgressBar_Small"] = getDefinitionByName("SJ_PKView_MpProgressBar_Small") as Class;
         this.resourceDic["SJ_PKView_ApGrid_Small"] = getDefinitionByName("SJ_PKView_ApGrid_Small") as Class;
         this.resourceDic["SJ_PKView_ApProgressBar_Small"] = getDefinitionByName("SJ_PKView_ApProgressBar_Small") as Class;
         this.resourceDic["SJ_PKView_HpProgressBar_Small"] = getDefinitionByName("SJ_PKView_HpProgressBar_Small") as Class;
         this.resourceDic["SJ_ChangeSoul_HP_Bar"] = getDefinitionByName("SJ_ChangeSoul_HP_Bar") as Class;
         this.resourceDic["InstanceView_Quick19"] = getDefinitionByName("InstanceView_Quick19") as Class;
         this.resourceDic["SJ_PKView_AvatarBezel"] = getDefinitionByName("SJ_PKView_AvatarBezel") as Class;
         this.resourceDic["SJ_PassRoomMate_HP_Bar"] = getDefinitionByName("SJ_PassRoomMate_HP_Bar") as Class;
         this.resourceDic["InstanceView_Quick20"] = getDefinitionByName("InstanceView_Quick20") as Class;
         this.resourceDic["SJ_AttackPanel_MC"] = getDefinitionByName("SJ_AttackPanel_MC") as Class;
         this.resourceDic["SJ_EmojiPanel_MC"] = getDefinitionByName("SJ_EmojiPanel_MC") as Class;
         this.resourceDic["SJ_RockingBar_MC"] = getDefinitionByName("SJ_RockingBar_MC") as Class;
         this.resourceDic["fla_EmojiBg_Mc"] = getDefinitionByName("fla_EmojiBg_Mc") as Class;
         this.resourceDic["SJ_Instance_FollowView_Beast"] = getDefinitionByName("SJ_Instance_FollowView_Beast") as Class;
         this.resourceDic["SJ_Instance_FollowView_BeastTip"] = getDefinitionByName("SJ_Instance_FollowView_BeastTip") as Class;
         this.resourceDic["SJ_CommonArea_FollowView"] = getDefinitionByName("SJ_CommonArea_FollowView") as Class;
         this.resourceDic["Fla_Player_Interactive_Mc"] = getDefinitionByName("Fla_Player_Interactive_Mc") as Class;
         this.resourceDic["Fla_BonFire_Mc"] = getDefinitionByName("Fla_BonFire_Mc") as Class;
         this.resourceDic["SJ_PKView_Shield_Mc"] = getDefinitionByName("SJ_PKView_Shield_Mc") as Class;
         this.resourceDic["SJ_Pass_Mask_MC"] = getDefinitionByName("SJ_Pass_Mask_MC") as Class;
         this.resourceDic["SJ_FiarRaceSoul_Mc"] = getDefinitionByName("SJ_FiarRaceSoul_Mc") as Class;
         this.resourceDic["SJ_PKView_ProgressBar_3_1"] = getDefinitionByName("SJ_PKView_ProgressBar_3_1") as Class;
         this.resourceDic["SJ_PKView_ProgressBar_Small_3_1"] = getDefinitionByName("SJ_PKView_ProgressBar_Small_3_1") as Class;
         this.resourceDic["SJ_PKView_ProgressBar_Big_3_1"] = getDefinitionByName("SJ_PKView_ProgressBar_Big_3_1") as Class;
         this.resourceDic["SJ_PKView_Grid_Small_3_1"] = getDefinitionByName("SJ_PKView_Grid_Small_3_1") as Class;
         this.resourceDic["SJ_PKView_Grid_Big_3_1"] = getDefinitionByName("SJ_PKView_Grid_Big_3_1") as Class;
         this.resourceDic["SJ_PKView_Grid_3_1"] = getDefinitionByName("SJ_PKView_Grid_3_1") as Class;
         this.resourceDic["SJ_Instance_Me_3_1"] = getDefinitionByName("SJ_Instance_Me_3_1") as Class;
         this.resourceDic["SJ_PKView_ProgressBar_3_2"] = getDefinitionByName("SJ_PKView_ProgressBar_3_2") as Class;
         this.resourceDic["SJ_PKView_ProgressBar_Small_3_2"] = getDefinitionByName("SJ_PKView_ProgressBar_Small_3_2") as Class;
         this.resourceDic["SJ_PKView_ProgressBar_Big_3_2"] = getDefinitionByName("SJ_PKView_ProgressBar_Big_3_2") as Class;
         this.resourceDic["SJ_PKView_Grid_Small_3_2"] = getDefinitionByName("SJ_PKView_Grid_Small_3_2") as Class;
         this.resourceDic["SJ_PKView_Grid_Big_3_2"] = getDefinitionByName("SJ_PKView_Grid_Big_3_2") as Class;
         this.resourceDic["SJ_PKView_Grid_3_2"] = getDefinitionByName("SJ_PKView_Grid_3_2") as Class;
         this.resourceDic["SJ_Instance_Me_3_2"] = getDefinitionByName("SJ_Instance_Me_3_2") as Class;
      }
   }
}

