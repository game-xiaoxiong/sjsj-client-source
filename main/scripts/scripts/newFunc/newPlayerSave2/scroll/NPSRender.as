package newFunc.newPlayerSave2.scroll
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import newFunc.newPlayerSave.NewPlayerSaveSend;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class NPSRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_achData:NPSLvData;
      
      private var m_selected:Boolean;
      
      private var m_txtlv1:F_label;
      
      private var m_mcFinish1:MovieClip;
      
      private var m_txtlv2:F_label;
      
      private var m_mcFinish2:MovieClip;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnGet1:SimpleButton;
      
      private var m_btnGet2:SimpleButton;
      
      public function NPSRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new NPSRender();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_NewPlayer_LvItem") as MovieClip;
         m_txtlv1 = new F_label(m_achRender["fla_txtLv1"]);
         m_txtlv2 = new F_label(m_achRender["fla_txtLv2"]);
         m_mcFinish1 = m_achRender["fla_mcHasGet1"];
         m_mcFinish1.visible = false;
         m_mcFinish2 = m_achRender["fla_mcHasGet2"];
         m_mcFinish2.visible = false;
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_gridVec.push(new F_absGrid(0,m_achRender["fla_mcGrid" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_btnGet1 = m_achRender["fla_btnGet1"];
         m_btnGet1.addEventListener("click",onGet1);
         m_btnGet1.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnGet2 = m_achRender["fla_btnGet2"];
         m_btnGet2.addEventListener("click",onGet2);
         m_btnGet2.filters = ColorTool.FILTER_GREY_COLOR;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      private function onGet1(param1:MouseEvent) : void
      {
         NewPlayerSaveSend.requestLvReward(1,m_achData.Id);
      }
      
      private function onGet2(param1:MouseEvent) : void
      {
         NewPlayerSaveSend.requestLvReward(2,m_achData.Id);
      }
      
      public function updateAchInfo(param1:NPSLvData) : void
      {
         var _loc4_:Vector.<PropBaseData> = undefined;
         var _loc9_:Vector.<PropBaseData> = undefined;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         m_mcFinish1.visible = false;
         m_mcFinish2.visible = false;
         m_gridVec[1].visible = false;
         m_gridVec[3].visible = false;
         m_txtlv1.text = "等级" + param1.Id;
         m_txtlv2.text = "等级" + param1.Id;
         var _loc3_:Object = NewPlayerSaveControl.getInstance().getLvReward(param1.Id,1);
         if(_loc3_ != null)
         {
            _loc4_ = StringUtil.readRewardVecFromXML(_loc3_["RewardList"]);
            m_gridVec[0].addOrUpdateIcon(_loc4_[0]);
         }
         var _loc2_:Object = NewPlayerSaveControl.getInstance().getLvReward(param1.Id,2);
         if(_loc2_ != null)
         {
            _loc9_ = StringUtil.readRewardVecFromXML(_loc2_["RewardList"]);
            m_gridVec[2].addOrUpdateIcon(_loc9_[0]);
            if(_loc9_.length > 1)
            {
               m_gridVec[3].addOrUpdateIcon(_loc9_[1]);
               m_gridVec[3].visible = true;
            }
         }
         if(NewPlayerSaveControl.getInstance().m_lv >= param1.Id)
         {
            m_btnGet1.filters = null;
            if(NewPlayerSaveControl.getInstance().m_isBuy)
            {
               m_btnGet2.filters = null;
            }
         }
         var _loc5_:Array = NewPlayerSaveControl.getInstance().lv1Arr;
         var _loc6_:Array = NewPlayerSaveControl.getInstance().lv2Arr;
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            if(param1.Id == _loc5_[_loc7_])
            {
               m_mcFinish1.visible = true;
               m_btnGet1.visible = false;
               this.m_achData.state1 = 1;
            }
            _loc7_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            if(param1.Id == _loc6_[_loc8_])
            {
               m_mcFinish2.visible = true;
               m_btnGet2.visible = false;
               this.m_achData.state2 = 1;
            }
            _loc8_++;
         }
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_achData = param1 as NPSLvData;
         updateAchInfo(m_achData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 10;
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

