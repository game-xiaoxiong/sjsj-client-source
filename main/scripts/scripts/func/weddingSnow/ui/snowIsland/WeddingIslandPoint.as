package func.weddingSnow.ui.snowIsland
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.specialReward.SpecialRewardControl;
   import func.weddingSnow.WeddingSnowControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class WeddingIslandPoint extends CommonSubUI
   {
      
      private var m_itemTip:F_itemTip;
      
      private var m_mcTip:MovieClip;
      
      public function WeddingIslandPoint(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:String = null;
         var _loc7_:AdventureGroup = null;
         var _loc2_:AdventureData = null;
         var _loc3_:Array = null;
         var _loc5_:Array = null;
         var _loc1_:Date = null;
         var _loc4_:int = 0;
         super.abs_initChildrenName();
         m_itemTip = new F_itemTip(m_content);
         m_itemTip.tipContent = "";
         m_parentPanel.pushMovingObject(m_content);
         m_content.addEventListener("click",onMouseClick);
         switch(m_uiIndex - 1)
         {
            case 0:
               _loc6_ = "开放时间:";
               _loc7_ = AdventureModel.getInstance().getGroupById(139);
               _loc3_ = _loc7_.getList();
               for each(_loc2_ in _loc3_)
               {
                  if(_loc2_ && _loc2_.timeList && _loc2_.timeList.length >= 1)
                  {
                     _loc6_ += "";
                     _loc1_ = DateManage.getInstance().getCheckedTime();
                     for each(_loc5_ in _loc2_.timeList)
                     {
                        if(!(int(_loc5_[4]) == 1 && !DateManage.getInstance().isHoliday))
                        {
                           _loc6_ = _loc6_ + _loc5_[0] + ":" + (_loc5_[1] > 9 ? _loc5_[1] : "0" + _loc5_[1]) + "-" + _loc5_[2] + ":" + (_loc5_[3] > 9 ? _loc5_[3] : "0" + _loc5_[3]);
                           _loc6_ = _loc6_ + "  ";
                        }
                     }
                     break;
                  }
               }
               m_itemTip.tipContent = _loc6_;
               break;
            case 2:
               m_mcTip = m_content["fla_mcTip"];
               SpecialRewardControl.getInstance().pushMovieClip(m_mcTip,38);
               _loc4_ = int(AdventureModel.getInstance().getLeaveEnterTime(138202));
               SpecialRewardControl.getInstance().updateCount(38,_loc4_);
               break;
            case 4:
               m_mcTip = m_content["fla_mcTip"];
               SpecialRewardControl.getInstance().pushMovieClip(m_mcTip,37);
               SpecialRewardControl.getInstance().updateCount(37,WeddingSnowControl.getInstance().dataIsland.catchRedLeaveTime);
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

