package func.PKRace.rank
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.PKRace.PKRaceControl;
   import net.protocol.pkWheel.Send;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class PKRaceRewardGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_descTxt:F_label;
      
      private var m_nameTxt:F_label;
      
      private var m_mcHoder:F_absGrid;
      
      private var m_getBtn:SimpleButton;
      
      private var m_mcGet:MovieClip;
      
      private var m_status:int = 2;
      
      private var m_stage:int;
      
      private var m_reward:int = 0;
      
      private var m_get:Boolean;
      
      public function PKRaceRewardGrid(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_descTxt = new F_label(m_view["fla_txtDesc"]);
         m_mcHoder = new F_absGrid(1,m_view["fla_mcIconHolder"]);
         m_getBtn = m_view["fla_btnGet"];
         m_mcGet = m_view["fla_mcGet"] as MovieClip;
         m_mcGet.visible = false;
         m_getBtn.addEventListener("click",onGetClick);
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         switch(m_status)
         {
            case 0:
               if(m_get)
               {
                  Send.sendGetWheelReward(m_stage);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("未达到领取奖励条件");
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未达到领取奖励条件");
         }
      }
      
      public function setData(param1:XML) : void
      {
         m_stage = param1.@Stage;
         var _loc2_:Array = StringUtil.extractStringToArrayArr(param1.@Pack);
         var _loc3_:Array = extractToNumberArr(String(param1.@Condition).split(","));
         var _loc4_:PropBaseData = GameData.g_propList.getProp(_loc2_[0][0]);
         if(_loc4_)
         {
            m_mcHoder.addOrUpdateIcon(_loc4_);
         }
         m_descTxt.text = param1.@Desc;
         checkRewardStatus(m_stage,param1.@Index);
         m_getBtn.filters = ColorTool.FILTER_GREY_COLOR;
         m_get = m_status == 0;
         if(m_get)
         {
            m_getBtn.filters = null;
         }
         m_mcGet.visible = m_status == 1;
      }
      
      private function checkRewardStatus(param1:int, param2:int) : void
      {
         var _loc3_:Array = PKRaceControl.getInstance().rankRewardList;
         var _loc4_:int = int(_loc3_.length);
         if(_loc4_ > param1)
         {
            if(_loc3_[param1])
            {
               m_reward = _loc3_[param1][1];
               if(m_reward == param2)
               {
                  m_status = _loc3_[param1][0];
               }
            }
         }
      }
      
      public function extractToNumberArr(param1:Array) : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc3_.length = param1.length;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_[_loc2_] = Number(param1[_loc2_]);
            _loc2_++;
         }
         return _loc3_;
      }
   }
}

