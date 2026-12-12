package func.nation
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class UnitedNationsUnionItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_level:MovieClip;
      
      private var m_expBar:MovieClip;
      
      private var m_expTxt:F_label;
      
      private var m_newsTxt:F_label;
      
      private var m_mcCountryBackGround:MovieClip;
      
      private var m_mcEnemyMark:MovieClip;
      
      private var m_iconVec:Vector.<F_absGrid>;
      
      private var m_nationName:MovieClip;
      
      private var m_nation:int;
      
      private var m_myNation:int;
      
      public function UnitedNationsUnionItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_absGrid = null;
         m_iconVec = new Vector.<F_absGrid>();
         _loc2_ = 0;
         while(_loc2_ <= 2)
         {
            _loc1_ = new F_absGrid(_loc2_,m_content["fla_mcReward" + _loc2_] as MovieClip);
            m_iconVec.push(_loc1_);
            _loc2_++;
         }
         m_mcCountryBackGround = m_content["fla_mcCountryBackGround"] as MovieClip;
         m_mcCountryBackGround.stop();
         m_mcEnemyMark = m_content["fla_mcEnemyMark"];
         m_nationName = m_content["fla_mcNationName"] as MovieClip;
         m_nationName.stop();
         m_level = m_content["fla_mcReputationLevel"] as MovieClip;
         m_level.stop();
         m_expBar = m_content["fla_mcExpBar"] as MovieClip;
         m_expBar.gotoAndStop(1);
         m_expTxt = new F_label(m_content["fla_txtExp"] as TextField);
         m_newsTxt = new F_label(m_content["fla_txtNationNews"] as TextField);
      }
      
      public function refreshContent() : void
      {
         var _loc3_:int = 0;
         var _loc2_:* = null;
         var _loc1_:UNRewardItemData = null;
         if(m_nation > 4)
         {
            m_nation = 4;
         }
         else if(m_nation < 1)
         {
            m_nation = 1;
         }
         var _loc5_:int = int(UnitedNationsModule.getInstance().priData[1]);
         var _loc6_:UnitedNationsHatredInfo = UnitedNationsXMLData.getInstance().getHatredInfoById(_loc5_);
         if(_loc6_ && _loc6_.isHate(this.m_nation))
         {
            this.m_mcEnemyMark.visible = true;
         }
         else
         {
            this.m_mcEnemyMark.visible = false;
         }
         var _loc4_:int = UnitedNationsXMLData.getInstance().getRewardCount(m_nation);
         _loc3_ = 0;
         while(_loc3_ <= 2)
         {
            _loc1_ = UnitedNationsXMLData.getInstance().getRewardByNationAndIndex(m_nation,_loc4_ - _loc3_ - 1);
            if(_loc1_)
            {
               m_iconVec[_loc3_].addOrUpdateIcon(_loc1_.rewardData);
            }
            else
            {
               m_iconVec[_loc3_].addOrUpdateIcon(null);
            }
            _loc3_++;
         }
         m_mcCountryBackGround.gotoAndStop(this.m_nation);
         m_nationName.gotoAndStop(m_nation);
         _loc6_ = UnitedNationsXMLData.getInstance().getHatredInfoById(m_nation);
         if(_loc6_.describe)
         {
            m_newsTxt.text = _loc6_.describe;
         }
         else
         {
            switch(m_nation - 1)
            {
               case 0:
                  m_newsTxt.text = "吴国上周贡献值竟超魏？吾且派人前去探虚实。";
                  break;
               case 1:
                  m_newsTxt.text = "边境战鬼屡来侵扰，忙啊\n香香不要赌气不回家…";
                  break;
               case 2:
                  m_newsTxt.text = "奸雄曹操眼红我们吴国富足，提防！提防！";
                  break;
               case 3:
                  m_newsTxt.text = "祝融MM在蜀国受了气？和她作对就是和群雄作对！";
            }
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = UnitedNationsModule.getInstance().getNationByIndex(this.m_index);
         var _loc2_:int = int(UnitedNationsModule.getInstance().priData[1]);
         if(this.m_nation != _loc1_ || this.m_myNation != _loc2_)
         {
            this.m_nation = _loc1_;
            this.m_myNation = _loc2_;
            this.refreshContent();
         }
         this.exp = UnitedNationsModule.getInstance().reputation[this.m_nation];
         this.m_mcCountryBackGround.gotoAndStop(UnitedNationsModule.getInstance().getWeeklyRank(this.m_nation));
      }
      
      public function set exp(param1:int) : void
      {
         if(param1 < UnitedNationsXMLData.getInstance().minExp)
         {
            param1 = UnitedNationsXMLData.getInstance().minExp;
         }
         else if(param1 > UnitedNationsXMLData.getInstance().maxExp)
         {
            param1 = UnitedNationsXMLData.getInstance().maxExp;
         }
         var _loc2_:Object = UnitedNationsXMLData.getInstance().getLevelByExp(param1);
         m_level.gotoAndStop(_loc2_["level"]);
         var _loc5_:int = int(_loc2_["minExp"]);
         var _loc3_:int = int(_loc2_["maxExp"]);
         var _loc4_:int = _loc3_ - _loc5_;
         param1 -= _loc5_;
         m_expBar.gotoAndStop(int(param1 / _loc4_ * 100));
         m_expTxt.text = param1 + "/" + _loc4_;
      }
   }
}

