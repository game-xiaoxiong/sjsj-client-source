package func.soulWalked
{
   import cfg.Global;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.medal.MedalItemData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.soulWalked.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class SoulWalkedRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_name:F_label;
      
      private var m_point:F_label;
      
      private var m_get:int;
      
      private var m_got0:F_button;
      
      private var m_got1:MovieClip;
      
      private var m_grid2:F_absGrid;
      
      private var m_grid3:F_absGrid;
      
      private var m_grids:Array;
      
      private var m_achData:MedalItemData;
      
      private var m_selected:Boolean;
      
      private var m_data:WalkedData;
      
      private var m_status:int;
      
      private var m_costMoney:int = 0;
      
      private var m_costItem:PropBaseData;
      
      private var m_exchangeId:int;
      
      public function SoulWalkedRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new SoulWalkedRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_WalkedRender") as MovieClip;
         m_name = new F_label(m_achRender["fla_textName"]);
         m_point = new F_label(m_achRender["fla_textPoint"]);
         m_got0 = new F_button(m_achRender["fla_btnGot"]);
         m_got1 = m_achRender["fla_mcGot"] as MovieClip;
         m_grid2 = new F_absGrid(3,m_achRender["fla_mcIcon2"]);
         m_grid3 = new F_absGrid(4,m_achRender["fla_mcIcon3"]);
         m_grids = [];
         m_grids.push(m_grid2,m_grid3);
         m_achRender["fla_mcMask1"].visible = false;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
         m_achRender.addEventListener("mouseOver",onMouseOver);
         m_achRender.addEventListener("mouseOut",onMouseOut);
         m_got0.addEventListener("click",onGotClickHandler);
      }
      
      private function removeListener() : void
      {
         m_achRender.removeEventListener("mouseOver",onMouseOver);
         m_achRender.removeEventListener("mouseOut",onMouseOut);
         m_got0.removeEventListener("click",onGotClickHandler);
      }
      
      private function onGotClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_status == 1)
         {
            PromptControl.getInstance().autoDestroyText(m_costItem.name + "不足");
            return;
         }
         if(m_costMoney > 0)
         {
            if(MoneyControl.getInstance().gold < m_costMoney)
            {
               PromptControl.getInstance().autoDestroyText("元宝不足");
               return;
            }
            _loc3_ = "确定使用" + m_costMoney + "元宝领取保送奖励吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            _loc2_.yesCallBack = onGet;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            onGet();
         }
      }
      
      private function onGet() : void
      {
         Send.sendSoulWalkedExchange(m_exchangeId);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_achRender["fla_mcMask1"].visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_achRender["fla_mcMask1"].visible = false;
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
      }
      
      public function updateAchInfo(param1:Object) : void
      {
         var _loc11_:PropBaseData = null;
         var _loc8_:int = 0;
         var _loc3_:Array = null;
         var _loc10_:PropBaseData = null;
         m_costMoney = 0;
         m_exchangeId = int(param1["ExchangeId"]);
         m_data = SoulWalkedControl.getInstance().getWalkedData(int(param1["MainType"]));
         m_name.text = param1["desc"];
         m_got1.visible = m_data.checkRewardStatus(param1) == 0;
         var _loc4_:Array = StringUtil.extractStringToArray(param1["Cost"],";");
         var _loc5_:String = "";
         var _loc6_:Array = StringUtil.extractStringToIntArray(_loc4_[0]);
         var _loc7_:Array = [];
         m_costItem = GameData.g_propList.getProp(_loc6_[0]);
         _loc5_ = "消耗：" + m_costItem.name + "x" + _loc6_[1];
         if(_loc4_.length > 1)
         {
            _loc7_ = StringUtil.extractStringToIntArray(_loc4_[1]);
            _loc11_ = GameData.g_propList.getProp(_loc7_[0]);
            m_costMoney = _loc7_[1];
            _loc5_ = _loc5_ + " " + _loc11_.name + "x" + _loc7_[1];
         }
         var _loc9_:int = m_data.itemNum;
         m_point.text = _loc5_;
         var _loc2_:Array = StringUtil.extractStringToArray(param1["RewardList"],";");
         m_grid2.visible = false;
         m_grid3.visible = false;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc3_ = StringUtil.extractStringToIntArray(_loc2_[_loc8_]);
            _loc10_ = GameData.g_propList.getProp(_loc3_[0]);
            if(_loc10_)
            {
               _loc10_.curHeapNum = _loc3_[1];
            }
            if(_loc8_ == 0)
            {
               m_grid3.addOrUpdateIcon(_loc10_);
               m_grid3.visible = true;
            }
            else
            {
               m_grid2.addOrUpdateIcon(_loc10_);
               m_grid2.visible = true;
            }
            _loc8_++;
         }
         m_status = m_data.checkRewardStatus(param1);
         m_got0.visible = m_status != 0;
         m_got0.button.filters = null;
         if(m_status == 1 && _loc9_ < _loc6_[1])
         {
            m_got0.button.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(_loc9_ >= _loc6_[1])
         {
            m_status = 2;
         }
      }
      
      public function hideGrids() : void
      {
         m_grid2.visible = false;
         m_grid3.visible = false;
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         updateAchInfo(param1);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height - 1;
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

