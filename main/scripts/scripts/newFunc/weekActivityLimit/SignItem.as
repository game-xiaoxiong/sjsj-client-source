package newFunc.weekActivityLimit
{
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import wx.core.UIComponent;
   
   public class SignItem extends CommonSubUI
   {
      
      private static const ITEM_COUNT:int = 3;
      
      private var m_uiIndex:int;
      
      private var m_btnGet:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_mcBackGround:MovieClip;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_mcGridVec:Vector.<F_absGrid>;
      
      private var m_reward:Object;
      
      public function SignItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_uiIndex = param3;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcGridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            if(m_content["fla_mcGrid" + (_loc1_ + 1)])
            {
               m_mcGridVec.push(new F_absGrid(_loc1_ + 1,m_content["fla_mcGrid" + (_loc1_ + 1)] as MovieClip));
            }
            _loc1_++;
         }
         m_mcBackGround = m_content["fla_mcBg"];
         m_btnGet = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_btnGet.addEventListener("click",onClick);
         m_mcHasGet = m_content["fla_mcHasGet"] as MovieClip;
         m_btnGet.visible = true;
         m_btnGet.addGrey(true);
         m_mcHasGet.visible = false;
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         WeekActivityLimitSend.requestSignRewardData(m_uiIndex + 4);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_mcBackGround.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcBackGround.filters = [];
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         if(!m_content)
         {
            return;
         }
         m_btnGet.visible = true;
         m_btnGet.addGrey(true);
         m_mcHasGet.visible = false;
         m_mcBackGround.gotoAndStop(m_uiIndex);
         m_reward = WeekActivityLimitControl.getInstance().getSignRewardById(m_uiIndex);
         var _loc9_:Array = CommonUtils.readRewardArrFromXML(m_reward["RewardList"]);
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc8_ = _loc9_[_loc4_];
            if(_loc8_ != null)
            {
               m_mcGridVec[_loc4_].addOrUpdateIcon(_loc8_);
               m_mcGridVec[_loc4_].visible = true;
            }
            else
            {
               m_mcGridVec[_loc4_].visible = false;
            }
            _loc4_++;
         }
         var _loc5_:Array = [];
         _loc5_ = WeekActivityLimitControl.getInstance().m_signCurrentDayArr;
         var _loc1_:int = m_uiIndex + 4;
         if(_loc5_.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               if(_loc5_[_loc6_][1] == 1)
               {
                  if(_loc1_ == _loc5_[_loc6_][0])
                  {
                     m_btnGet.addGrey(false);
                  }
               }
               _loc6_++;
            }
         }
         var _loc2_:Array = [];
         _loc2_ = WeekActivityLimitControl.getInstance().m_signRewardArr;
         if(_loc2_.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc7_];
               if(_loc3_[1] == 1 && _loc3_[0] == _loc1_)
               {
                  m_btnGet.visible = false;
                  m_mcHasGet.visible = true;
               }
               _loc7_++;
            }
         }
      }
   }
}

