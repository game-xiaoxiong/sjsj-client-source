package ui.pkkingevaluate
{
   import control.data.PKKingDanData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class PKKingEvaluateWinningGroup
   {
      
      private var m_mcView:MovieClip;
      
      private var m_vecReward:Vector.<F_absGrid>;
      
      private var m_vecTxtNames:Vector.<F_label>;
      
      private var m_vecTxtWins:Vector.<F_label>;
      
      private var m_index:int;
      
      public function PKKingEvaluateWinningGroup(param1:MovieClip, param2:int)
      {
         super();
         m_mcView = param1;
         m_index = param2;
         initView();
      }
      
      private function initView() : void
      {
         var _loc1_:int = 0;
         m_vecReward = new Vector.<F_absGrid>();
         m_vecTxtNames = new Vector.<F_label>();
         m_vecTxtWins = new Vector.<F_label>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_vecReward.push(new F_absGrid(_loc1_,m_mcView["fla_mcGrid" + _loc1_]));
            m_vecTxtNames.push(new F_label(m_mcView["fla_txtName" + _loc1_]));
            m_vecTxtWins.push(new F_label(m_mcView["fla_txtRate" + _loc1_]));
            _loc1_++;
         }
      }
      
      public function update(param1:Array) : void
      {
         var _loc6_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc3_:* = 0;
         var _loc5_:int = 0;
         var _loc8_:String = null;
         if(param1 == null)
         {
            return;
         }
         if(m_vecReward == null)
         {
            return;
         }
         var _loc2_:int = 0;
         for each(var _loc7_:String in param1)
         {
            _loc4_ = int(_loc7_);
            _loc6_ = GameData.g_propList.getProp(_loc4_);
            if(_loc6_ != null)
            {
               m_vecReward[_loc2_].addOrUpdateIcon(_loc6_);
               m_vecTxtNames[_loc2_].text = _loc6_.name;
               _loc2_++;
            }
         }
         if(_loc2_ < m_vecReward.length)
         {
            _loc3_ = _loc2_;
            while(_loc3_ < m_vecReward.length)
            {
               m_vecReward[_loc2_].addOrUpdateIcon(null);
               m_vecTxtNames[_loc2_].text = "";
               _loc3_++;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc8_ = PKKingDanData.instance.getWinRate(m_index,_loc5_);
            m_vecTxtWins[_loc5_].text = _loc8_;
            _loc5_++;
         }
      }
   }
}

