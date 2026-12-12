package func.StarImage
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.starImage.Send;
   import ui.commonComponent.CommonFilterPack;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class StarImageRewardItem
   {
      
      public var LotteryId:int;
      
      public var ItemData:PropBaseData;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_lock:Boolean;
      
      private var m_select:Boolean;
      
      private var m_taskNum:int;
      
      private var m_rare:int;
      
      private var m_txtCount:F_label;
      
      private var m_count:int;
      
      private var m_brightTransform:CommonFilterPack;
      
      private var m_id:int;
      
      private var m_content:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_mcGot:MovieClip;
      
      private var m_mcRedot:MovieClip;
      
      private var m_status:int;
      
      private var m_stage:int;
      
      private var m_mcTage:MovieClip;
      
      public function StarImageRewardItem(param1:int, param2:MovieClip)
      {
         super();
         m_id = param1;
         m_content = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcGot = m_content["fla_mcGot"];
         m_mcRedot = m_content["fla_mcRedot"];
         m_grid = new F_absGrid(0,m_content["fla_mcReward"]);
         m_mcRedot.visible = false;
         m_mcGot.visible = false;
         m_mcGot.mouseEnabled = false;
         m_mcTage = m_content["fla_mcTage"];
         if(m_mcTage)
         {
            m_mcTage.gotoAndStop(1);
         }
         m_content.addEventListener("click",onGetClick);
      }
      
      public function update(param1:int, param2:Object) : void
      {
         m_stage = param1;
         var _loc3_:Array = StringUtil.extractStringToArray(param2["RewardList"],";");
         var _loc4_:Array = StringUtil.extractStringToIntArray(_loc3_[0]);
         var _loc5_:PropBaseData = GameData.g_propList.getProp(_loc4_[0]);
         if(_loc5_)
         {
            _loc5_.curHeapNum = _loc4_[1];
         }
         m_grid.addOrUpdateIcon(_loc5_);
         m_status = StarImageControl.getInstance().checkStarRewardStatus(param1,m_id);
         m_mcGot.visible = m_status == 1;
         m_mcRedot.visible = m_status == 2;
         if(m_mcTage)
         {
            if(m_status == 0)
            {
               m_mcTage.gotoAndStop(1);
            }
            else
            {
               m_mcTage.gotoAndStop(2);
            }
         }
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         if(m_status == 2)
         {
            Send.sendGetStarReward(m_stage,m_id);
         }
      }
   }
}

