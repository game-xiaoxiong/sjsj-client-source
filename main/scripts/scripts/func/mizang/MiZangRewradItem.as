package func.mizang
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class MiZangRewradItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var m_currSignDay:int;
      
      private var m_isBuy1:int;
      
      private var m_isBuy2:int;
      
      private var m_isHad:Boolean = false;
      
      public function MiZangRewradItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:PropBaseData = null;
         m_mcLock = m_content["fla_mcLock"];
         m_mcLock.visible = m_type != 1;
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_mcState = m_content["fla_mcState"];
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         if(m_type != 1)
         {
            m_mcState.gotoAndStop(1 + (m_type - 1) * 3);
         }
         else
         {
            m_mcState.gotoAndStop(2);
         }
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"] as MovieClip);
         m_data = MiZangControl.getInstance().getRewardDataById(m_index + 7 * (m_type - 1),m_type);
         var _loc1_:Array = CommonUtils.readRewardArrFromXML(m_data["RewardList"]);
         if(_loc1_ != null && _loc1_.length > 0)
         {
            _loc2_ = _loc1_[0];
            m_grid.addOrUpdateIcon(_loc2_);
         }
         m_content.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         MiZangSend.requestReward(m_type,m_index);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = MiZangControl.getInstance().m_rewardList;
         m_isHad = false;
         if(_loc1_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_][0] == m_type && _loc1_[_loc2_][1] == m_index)
               {
                  m_isHad = _loc1_[_loc2_][2] == 1;
               }
               _loc2_++;
            }
         }
         m_currSignDay = MiZangControl.getInstance().m_signCount;
         m_isBuy1 = MiZangControl.getInstance().m_isBuy1;
         m_isBuy2 = MiZangControl.getInstance().m_isBuy2;
         m_mcRedPoint.visible = false;
         m_content.buttonMode = false;
         if(m_currSignDay >= m_index)
         {
            if(m_type == 1)
            {
               m_mcState.gotoAndStop(3);
               m_mcRedPoint.visible = !m_isHad;
               m_content.buttonMode = !m_isHad;
            }
            if(m_type == 2 && m_isBuy1 >= 1)
            {
               m_mcState.gotoAndStop(6);
               m_mcRedPoint.visible = !m_isHad;
               m_content.buttonMode = !m_isHad;
            }
            if(m_type == 3 && m_isBuy2 >= 1)
            {
               m_mcState.gotoAndStop(9);
               m_mcRedPoint.visible = !m_isHad;
               m_content.buttonMode = !m_isHad;
            }
            if(m_isHad)
            {
               if(m_type != 1)
               {
                  m_mcState.gotoAndStop(2 + (m_type - 1) * 3);
               }
               else
               {
                  m_mcState.gotoAndStop(2);
               }
            }
         }
         else
         {
            m_mcRedPoint.visible = false;
            m_content.buttonMode = false;
            if(m_type != 1)
            {
               m_mcState.gotoAndStop(1 + (m_type - 1) * 3);
            }
            else
            {
               m_mcState.gotoAndStop(1);
            }
         }
         m_mcHad.visible = m_isHad;
         if(m_type == 2)
         {
            m_mcLock.visible = m_isBuy1 == 0;
         }
         if(m_type == 3)
         {
            m_mcLock.visible = m_isBuy2 == 0;
         }
      }
   }
}

