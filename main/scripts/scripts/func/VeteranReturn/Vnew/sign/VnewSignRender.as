package func.VeteranReturn.Vnew.sign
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
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class VnewSignRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_achData:VnewSignData;
      
      private var m_selected:Boolean;
      
      private var m_txtDay:F_label;
      
      private var m_mcNoFinish:MovieClip;
      
      private var m_mcFinish:MovieClip;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnGet:SimpleButton;
      
      public function VnewSignRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new VnewSignRender();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_VeteranReturnNew_SignItem") as MovieClip;
         m_txtDay = new F_label(m_achRender["fla_txtDay"]);
         m_mcNoFinish = m_achRender["fla_mcUnFinish"];
         m_mcFinish = m_achRender["fla_mcFinish"];
         m_mcFinish.visible = false;
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_gridVec.push(new F_absGrid(0,m_achRender["fla_grid" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_btnGet = m_achRender["fla_btnGetReward"];
         m_btnGet.visible = false;
         m_btnGet.addEventListener("click",onGet);
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         VeteranReturnSend.requestSignReward(m_achData.Id);
      }
      
      public function updateAchInfo(param1:VnewSignData) : void
      {
         var _loc5_:int = 0;
         var _loc6_:PropBaseData = null;
         m_txtDay.text = "第" + param1.Id + "天";
         var _loc2_:Object = VeteranReturnNewControl.getInstance().getRewardDataById(param1.Id);
         var _loc3_:Array = CommonUtils.readRewardArrFromXML(_loc2_["DayReward"]);
         var _loc4_:int = VeteranReturnNewControl.getInstance().m_currentSignDay;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc6_ = _loc3_[_loc5_];
            m_gridVec[_loc5_].addOrUpdateIcon(_loc6_);
            _loc5_++;
         }
         m_mcNoFinish.visible = _loc4_ < param1.Id;
         m_btnGet.visible = _loc4_ >= param1.Id && param1.state == 0;
         m_mcFinish.visible = param1.state == 1;
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_achData = param1 as VnewSignData;
         updateAchInfo(m_achData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 2;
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

