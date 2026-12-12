package func.destinyTrial
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.destinyTrial.Send;
   import ui.options.OptionsControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class TrialSocialRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_data:FriendRoleData;
      
      private var m_iconBitmap:ResetBitmap;
      
      private var m_icon:F_absGrid;
      
      private var m_icon2:F_absGrid;
      
      private var m_vip:MovieClip;
      
      private var m_nameTxt:F_label;
      
      private var m_lineTxt:F_label;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_mcHelped:MovieClip;
      
      private var m_mcHelpMe:MovieClip;
      
      private var m_mcMyHelped:MovieClip;
      
      public function TrialSocialRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new TrialSocialRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_TaskFriendRender") as MovieClip;
         m_vip = m_achRender["fla_mcV"] as MovieClip;
         m_vip.mouseChildren = false;
         m_vip.mouseEnabled = false;
         m_iconBitmap = new ResetBitmap();
         m_vip.addChild(m_iconBitmap);
         m_icon = new F_absGrid(1,m_achRender["fla_mcIcon"]);
         m_icon2 = new F_absGrid(1,m_achRender["fla_mcIcon2"]);
         (m_achRender["fla_mcTorch"] as MovieClip).visible = false;
         m_nameTxt = new F_label(m_achRender["fla_textName"]);
         m_lineTxt = new F_label(m_achRender["fla_textLine"]);
         m_nameTxt.textField.mouseEnabled = true;
         m_nameTxt.textField.selectable = false;
         m_nameTxt.textField.addEventListener("click",onShowOption);
         m_mcHelped = m_achRender["fla_mcHelped"] as MovieClip;
         m_mcMyHelped = m_achRender["fla_mcMyHelped"] as MovieClip;
         m_mcHelpMe = m_achRender["fla_mcHelpMe"] as MovieClip;
         m_btnHelp = m_achRender["fla_btnHelp"] as SimpleButton;
         m_mcHelped.visible = false;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data.id;
            _loc2_.name = m_data.name;
            OptionsControl.getInstance().showList(3,_loc2_);
         }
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
         m_btnHelp.addEventListener("click",onHelpedClickHandler);
      }
      
      private function removeListener() : void
      {
         m_achRender.removeEventListener("mouseOver",onMouseOver);
         m_achRender.removeEventListener("mouseOut",onMouseOut);
         m_btnHelped.removeEventListener("click",onHelpedClickHandler);
      }
      
      private function onHelpedClickHandler(param1:MouseEvent) : void
      {
         DestinyTrialControl.getInstance().refreshAllSocialRender = false;
         DestinyTrialControl.getInstance().socialRender = this;
         Send.sendDestinyTrialSocialHelp(this.m_data.id);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
      
      public function updateAchInfo(param1:FriendRoleData) : void
      {
         var _loc2_:int = 0;
         m_data = param1;
         if(m_data)
         {
            if(m_data.line > 0)
            {
               m_lineTxt.text = m_data.line.toString() + " 线";
            }
            else
            {
               m_lineTxt.text = " ";
            }
            m_nameTxt.htmlText = getPlayerLink(m_data.name);
            _loc2_ = int(m_data.VIPWeight);
            if(m_data.VIPWeight > 0)
            {
               m_vip.visible = true;
               m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(m_data.VIPWeight,1));
            }
            else
            {
               m_vip.visible = false;
            }
            if(m_data.sex == 0)
            {
               m_icon.visible = false;
               m_icon2.visible = true;
            }
            else
            {
               m_icon.visible = true;
               m_icon2.visible = false;
            }
            if(m_data.online == 1)
            {
               m_achRender["fla_mcIcon"].filters = null;
               m_achRender["fla_mcIcon2"].filters = null;
            }
            else
            {
               m_achRender["fla_mcIcon"].filters = ColorTool.FILTER_GREY_COLOR;
               m_achRender["fla_mcIcon2"].filters = ColorTool.FILTER_GREY_COLOR;
               m_vip.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_btnHelp.visible = m_data.helpStatus == 0 || m_data.helpStatus == 3;
            m_mcMyHelped.visible = m_data.helpStatus == 1;
            m_mcHelpMe.visible = m_data.helpStatus == 3;
            m_mcHelped.visible = m_data.helpStatus == 2;
         }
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
         measuredHeight = m_achRender.height - 3;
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

