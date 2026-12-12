package data.gp
{
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class GPLevelData
   {
      
      public static const WeekReward:int = 0;
      
      public static const ExpIncrease:int = 1;
      
      public static const MaxEnergy:int = 2;
      
      public static const EnergyToExp:int = 3;
      
      public static const ExtraStamina:int = 4;
      
      public static const Revive:int = 5;
      
      public static const Redraw:int = 6;
      
      public static const FriendMax:int = 7;
      
      public static const ExtraBag:int = 8;
      
      public static const GPMark:int = 9;
      
      public static const GoldName:int = 10;
      
      public static const GPQuicken:int = 11;
      
      public static const ServerGC:int = 12;
      
      public static const SpecialWine:int = 13;
      
      public static const SpecialResearch:int = 14;
      
      public static const WolongJump:int = 15;
      
      public static const SpeedCompete:int = 16;
      
      public static const RIGHT_COUNT:int = 17;
      
      private var weekRewardDesc:String;
      
      private var weekRewardIcon:String;
      
      private var expIncreaseDesc:String;
      
      private var expIncreaseIcon:String;
      
      private var maxEnergyDesc:String;
      
      private var maxEnergyIcon:String;
      
      private var energyToExpDesc:String;
      
      private var energyToExpIcon:String;
      
      private var extraStaminaDesc:String;
      
      private var extraStaminaIcon:String;
      
      private var reviveDesc:String;
      
      private var reviveIcon:String;
      
      private var redrawDesc:String;
      
      private var redrawIcon:String;
      
      private var friendMaxDesc:String;
      
      private var friendMaxIcon:String;
      
      private var extraBagDesc:String;
      
      private var extraBagIcon:String;
      
      private var GPMarkDesc:String;
      
      private var GPMarkIcon:String;
      
      private var goldNameDesc:String;
      
      private var goldNameIcon:String;
      
      private var GPQuickenDesc:String;
      
      private var GPQuickenIcon:String;
      
      private var serverGCDesc:String;
      
      private var serverGCIcon:String;
      
      private var specialWineDesc:String;
      
      private var specialWineIcon:String;
      
      private var specialResearched:String;
      
      private var specialResearchedIcon:String;
      
      private var wolongJumpDesc:String;
      
      private var wolongJumpIcon:String;
      
      private var speedCompeteDesc:String;
      
      private var speedCompeteIcon:String;
      
      private var m_rightDescribe:String;
      
      private var m_rightVec:Vector.<GPGridData>;
      
      private var m_GPIcon:String;
      
      private var m_openRewardVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_weekRewardVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_level:int;
      
      private var m_power:int;
      
      private var m_openRewardSpecial:int;
      
      private var m_clothBag:int;
      
      public function GPLevelData(param1:XML)
      {
         super();
         this.m_rightVec = new Vector.<GPGridData>();
         this.getData(param1);
      }
      
      public function get weekRewardVec() : Vector.<PropBaseData>
      {
         return this.m_weekRewardVec;
      }
      
      public function get openRewardVec() : Vector.<PropBaseData>
      {
         return this.m_openRewardVec;
      }
      
      public function get openRewardSpecial() : int
      {
         return this.m_openRewardSpecial;
      }
      
      private function getData(param1:XML) : void
      {
         this.m_level = int(param1.attribute("VipLv"));
         this.m_power = int(param1.attribute("Power"));
         this.weekRewardDesc = param1.attribute("WeekRewardDesc");
         this.weekRewardIcon = param1.attribute("WeekRewardIcon");
         this.m_rightVec[WeekReward] = new GPGridData(WeekReward,this.m_level,this.weekRewardDesc,this.weekRewardIcon);
         this.expIncreaseDesc = param1.attribute("ExpIncreaseDesc");
         this.expIncreaseIcon = param1.attribute("ExpIncreaseIcon");
         this.m_rightVec[ExpIncrease] = new GPGridData(ExpIncrease,this.m_level,this.expIncreaseDesc,this.expIncreaseIcon);
         this.maxEnergyDesc = param1.attribute("MaxEnergyDesc");
         this.maxEnergyIcon = param1.attribute("MaxEnergyIcon");
         this.m_rightVec[MaxEnergy] = new GPGridData(MaxEnergy,this.m_level,this.maxEnergyDesc,this.maxEnergyIcon);
         this.energyToExpDesc = param1.attribute("EnergyToExpDesc");
         this.energyToExpIcon = param1.attribute("EnergyToExpIcon");
         this.m_rightVec[EnergyToExp] = new GPGridData(EnergyToExp,this.m_level,this.energyToExpDesc,this.energyToExpIcon);
         this.extraStaminaDesc = param1.attribute("ExtraStaminaDesc");
         this.extraStaminaIcon = param1.attribute("ExtraStaminaIcon");
         this.m_rightVec[ExtraStamina] = new GPGridData(ExtraStamina,this.m_level,this.extraStaminaDesc,this.extraStaminaIcon);
         this.reviveDesc = param1.attribute("ReviveDesc");
         this.reviveIcon = param1.attribute("ReviveIcon");
         this.m_rightVec[Revive] = new GPGridData(Revive,this.m_level,this.reviveDesc,this.reviveIcon);
         this.redrawDesc = param1.attribute("RedrawDesc");
         this.redrawIcon = param1.attribute("RedrawIcon");
         this.m_rightVec[Redraw] = new GPGridData(Redraw,this.m_level,this.redrawDesc,this.redrawIcon);
         this.friendMaxDesc = param1.attribute("FriendMaxDesc");
         this.friendMaxIcon = param1.attribute("FriendMaxIcon");
         this.m_rightVec[FriendMax] = new GPGridData(FriendMax,this.m_level,this.friendMaxDesc,this.friendMaxIcon);
         this.extraBagDesc = param1.attribute("ExtraBagDesc");
         this.extraBagIcon = param1.attribute("ExtraBagIcon");
         this.m_rightVec[ExtraBag] = new GPGridData(ExtraBag,this.m_level,this.extraBagDesc,this.extraBagIcon);
         this.GPMarkDesc = param1.attribute("GPMarkDesc");
         this.GPMarkIcon = param1.attribute("GPMarkIcon");
         this.m_rightVec[GPMark] = new GPGridData(GPMark,this.m_level,this.GPMarkDesc,this.GPMarkIcon);
         this.goldNameDesc = param1.attribute("GoldNameDesc");
         this.goldNameIcon = param1.attribute("GoldNameIcon");
         this.m_rightVec[GoldName] = new GPGridData(GoldName,this.m_level,this.goldNameDesc,this.goldNameIcon);
         this.GPQuickenDesc = param1.attribute("GPQuickenDesc");
         this.GPQuickenIcon = param1.attribute("GPQuickenIcon");
         this.m_rightVec[GPQuicken] = new GPGridData(GPQuicken,this.m_level,this.GPQuickenDesc,this.GPQuickenIcon);
         this.serverGCDesc = param1.attribute("ServerGCDesc");
         this.serverGCIcon = param1.attribute("ServerGCIcon");
         this.m_rightVec[ServerGC] = new GPGridData(ServerGC,this.m_level,this.serverGCDesc,this.serverGCIcon);
         this.specialWineDesc = param1.attribute("SpecialWineDesc");
         this.specialWineIcon = param1.attribute("SpecialWineIcon");
         this.m_rightVec[SpecialWine] = new GPGridData(SpecialWine,this.m_level,this.specialWineDesc,this.specialWineIcon);
         this.specialResearched = param1.attribute("SpecialResearched");
         this.specialResearchedIcon = param1.attribute("SpecialResearchedIcon");
         this.m_rightVec[SpecialResearch] = new GPGridData(SpecialWine,this.m_level,this.specialResearched,this.specialResearchedIcon);
         this.wolongJumpDesc = param1.attribute("WolongJumpDesc");
         this.wolongJumpIcon = param1.attribute("WolongJumpIcon");
         this.m_rightVec[WolongJump] = new GPGridData(WolongJump,this.m_level,this.wolongJumpDesc,this.wolongJumpIcon);
         this.speedCompeteDesc = param1.attribute("SpeedCompeteDesc");
         this.speedCompeteIcon = param1.attribute("SpeedCompeteIcon");
         this.m_rightVec[SpeedCompete] = new GPGridData(SpeedCompete,this.m_level,this.speedCompeteDesc,this.speedCompeteIcon);
         this.m_weekRewardVec = StringUtil.readRewardVecFromXML(param1.attribute("WeekRewardItem"));
         this.m_openRewardVec = StringUtil.readRewardVecFromXML(param1.attribute("OpenReward"));
         this.m_GPIcon = param1.attribute("GPIcon");
         this.m_rightDescribe = param1.attribute("RightDescribe");
         this.m_clothBag = int(param1.attribute("ExtraClothBag"));
         this.m_openRewardSpecial = int(param1.attribute("OpenRewardSpecial"));
      }
      
      public function getGridData(param1:int) : GPGridData
      {
         var _loc2_:GPGridData = this.m_rightVec[param1];
         if(_loc2_.describe == "")
         {
            return null;
         }
         return _loc2_;
      }
      
      public function get GPIcon() : String
      {
         return this.m_GPIcon;
      }
      
      public function get clothBag() : int
      {
         return this.m_clothBag;
      }
      
      public function get power() : int
      {
         return this.m_power;
      }
      
      public function get rightDescribe() : String
      {
         return this.m_rightDescribe;
      }
   }
}

