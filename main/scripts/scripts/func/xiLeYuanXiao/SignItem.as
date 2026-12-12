package func.xiLeYuanXiao
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.changcheng.ChangChengControl;
   import func.changcheng.ChangChengSend;
   import func.signGift.SignGiftControl;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class SignItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcState:MovieClip;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnBuQian:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_grid1:F_absGrid;
      
      private var m_state:int = 0;
      
      private var m_mcRedPoint:MovieClip;
      
      public function SignItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid1 = new F_absGrid(0,m_content["fla_grid1"]);
         m_mcState = m_content["fla_mcBg"];
         m_mcState.gotoAndStop(m_index);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_btnGet = m_content["fla_btnGet"];
         m_btnGet.addEventListener("click",onBtnClick1);
         m_btnBuQian = m_content["fla_btnBuQian"];
         m_btnBuQian.addEventListener("click",onBtnClick2);
         m_btnBuQian.visible = false;
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
      }
      
      public function update() : void
      {
         var _loc6_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         this.m_state = 0;
         var _loc1_:Object = SignGiftControl.getInstance().getDataById(m_index);
         if(_loc1_ != null)
         {
            _loc6_ = StringUtil.extractStringToArrayInArray(_loc1_["Reward"]);
            _loc5_ = GameData.g_propList.getProp(_loc6_[0][0]);
            _loc5_.curHeapNum = _loc6_[0][1];
            m_grid.addOrUpdateIcon(_loc5_);
            _loc3_ = GameData.g_propList.getProp(_loc6_[1][0]);
            _loc3_.curHeapNum = _loc6_[1][1];
            m_grid1.addOrUpdateIcon(_loc3_);
         }
         m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
         if(ChangChengControl.getInstance().m_signDay >= m_index)
         {
            this.m_state = 1;
            m_btnGet.filters = null;
         }
         var _loc2_:Array = ChangChengControl.getInstance().m_signList;
         if(_loc2_ != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] == m_index)
               {
                  this.m_state = 2;
               }
               _loc4_++;
            }
         }
         if(this.m_state == 1 || this.m_state == 2)
         {
            m_grid.content.filters = null;
            m_grid1.content.filters = null;
         }
         else if(ChangChengControl.getInstance().m_isCanBuQian + ChangChengControl.getInstance().m_signDay >= m_index)
         {
            m_grid.content.filters = null;
            m_grid1.content.filters = null;
         }
         else
         {
            m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_grid1.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_btnGet.visible = this.m_state != 2;
         m_mcHad.visible = this.m_state == 2;
         m_mcRedPoint.visible = this.m_state == 1;
         m_btnBuQian.visible = this.m_state == 0 && ChangChengControl.getInstance().m_isCanBuQian + ChangChengControl.getInstance().m_signDay >= m_index;
      }
      
      private function onBtnClick1(param1:MouseEvent) : void
      {
         ChangChengSend.requestGetSignReward(m_index);
      }
      
      private function onBtnClick2(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onOk:* = function():void
         {
            ChangChengSend.requestRetro();
         };
         var _prompt:PromptMsgCanCallBack = new PromptMsgCanCallBack("是否花费10元宝进行补签？","提示",2,onOk);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_prompt);
      }
   }
}

