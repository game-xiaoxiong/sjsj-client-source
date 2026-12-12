package func.VeteranReturn
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class VeteranReturnTaskGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnGet:SimpleButton;
      
      private var m_txtTask:F_label;
      
      private var m_mcGet:MovieClip;
      
      private var m_data:Object;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      public function VeteranReturnTaskGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         m_mcGet = m_content["fla_mcGet"];
         m_mcGet.visible = false;
         m_txtTask = new F_label(m_content["fla_txtTask"]);
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = new F_absGrid(_loc1_,m_content["fla_mcItem" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
         m_btnGet = m_content["fla_btnGet"] as SimpleButton;
         this.m_btnGet.addEventListener("click",onGetClick);
         m_btnGo = m_content["fla_btnGo"] as SimpleButton;
         this.m_btnGo.addEventListener("click",onGoClick);
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         if(!this.m_data)
         {
            PromptControl.getInstance().autoDestroyText("任务不存在");
            return;
         }
         VeteranReturnSend.requestVeteranReturnReward(int(this.m_data["Id"]));
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(int(this.m_data["goType"]),int(this.m_data["GoParam"]));
         VeteranReturnControl.getInstance().closePanel();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Boolean = false;
         var _loc6_:Vector.<PropBaseData> = undefined;
         var _loc9_:F_absGrid = null;
         var _loc7_:int = 0;
         m_data = param1;
         if(param1)
         {
            _loc8_ = int(param1["Id"]);
            _loc3_ = int(param1["Progress"]);
            _loc2_ = int(param1["Day"]);
            _loc5_ = VeteranReturnControl.getInstance().getTaskProgress(_loc8_);
            if(VeteranReturnControl.getInstance().day >= _loc2_)
            {
               this.m_btnGo.visible = _loc5_ < _loc3_;
            }
            else
            {
               this.m_btnGo.visible = false;
            }
            _loc4_ = VeteranReturnControl.getInstance().checkGetTaskReward(_loc8_);
            this.m_mcGet.visible = _loc4_;
            this.m_btnGet.visible = _loc5_ >= _loc3_ && !_loc4_;
            if(int(param1["GoParam"]) == 0)
            {
               this.m_btnGo.visible = false;
            }
            this.m_txtTask.text = param1["Desc"] + "(" + _loc5_ + "/" + _loc3_ + ")";
            _loc6_ = StringUtil.readRewardVecFromXML(param1["RewardList"]);
            _loc7_ = 0;
            while(_loc7_ < 3)
            {
               _loc9_ = this.m_gridVec[_loc7_];
               if(_loc6_.length > _loc7_)
               {
                  _loc9_.visible = true;
                  _loc9_.addOrUpdateIcon(_loc6_[_loc7_]);
               }
               else
               {
                  _loc9_.visible = false;
                  _loc9_.addOrUpdateIcon(null);
               }
               _loc7_++;
            }
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

