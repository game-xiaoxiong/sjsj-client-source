package func.VeteranReturn.Vnew.yangcheng
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.VeteranReturn.VeteranReturnSend;
   import func.VeteranReturn.Vnew.VeteranReturnNewControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.LinkUtils;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class VnewYangChengRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_achData:VnewYangChengData;
      
      private var m_selected:Boolean;
      
      private var m_txtDay:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtProgress:F_label;
      
      private var m_mcFinish:MovieClip;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_data:Object;
      
      public function VnewYangChengRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new VnewYangChengRender();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_VeteranReturnNew_YangChengItem") as MovieClip;
         m_txtDay = new F_label(m_achRender["fla_txtTitle"]);
         m_txtDesc = new F_label(m_achRender["fla_txtDesc"]);
         m_mcProgress = m_achRender["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_txtProgress = new F_label(m_achRender["fla_mcProgress"]["fla_mcPercentage"]);
         m_mcFinish = m_achRender["fla_mcHad"];
         m_mcFinish.visible = false;
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_gridVec.push(new F_absGrid(0,m_achRender["fla_grid" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_btnGet = m_achRender["fla_btnGetReward"];
         m_btnGet.visible = false;
         m_btnGet.addEventListener("click",onGet);
         m_btnGo = m_achRender["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         VeteranReturnSend.requestVeteranReturnReward(m_achData.Id);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(int(m_data["goType"]),int(m_data["GoParam"]));
         VeteranReturnNewControl.getInstance().closePanel();
      }
      
      public function updateAchInfo(param1:VnewYangChengData) : void
      {
         var _loc4_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc2_:Object = VeteranReturnNewControl.getInstance().getTaskDataById(param1.Id);
         m_data = _loc2_;
         var _loc3_:Array = CommonUtils.readRewardArrFromXML(_loc2_["RewardList"]);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc5_ = _loc3_[_loc4_];
            m_gridVec[_loc4_].addOrUpdateIcon(_loc5_);
            _loc4_++;
         }
         m_txtDesc.text = _loc2_["Desc"];
         m_txtDay.text = _loc2_["Title"];
         m_txtProgress.text = param1.Progress + "/" + _loc2_["Progress"];
         m_btnGo.visible = param1.Progress < int(_loc2_["Progress"]);
         m_btnGet.visible = param1.state == 0 && param1.Progress >= int(_loc2_["Progress"]);
         m_mcFinish.visible = param1.state == 1;
         var _loc6_:int = param1.Progress / int(m_data["Progress"]) * 100;
         m_mcProgress.gotoAndStop(_loc6_);
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_achData = param1 as VnewYangChengData;
         updateAchInfo(m_achData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 15;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

