package func.theRevenant.help
{
   import cfg.Global;
   import control.data.DataMonsterControl;
   import control.load.ResetBitmap;
   import data.map.MonsterInfo;
   import flash.display.MovieClip;
   import func.theRevenant.TheRevenantControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class TheRevenantRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_achData:TheRevenantItemData;
      
      private var m_selected:Boolean;
      
      private var m_txtName:F_label;
      
      private var m_txtDmg:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_txtBossName:F_label;
      
      private var m_mcQuality:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_mcZhanLi:MovieClip;
      
      private var m_txtZhanli:F_label;
      
      private var m_mcHead:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_mcFindState:MovieClip;
      
      public function TheRevenantRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new TheRevenantRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_TheRevenantPanel_HelpItem") as MovieClip;
         m_txtName = new F_label(m_achRender["fla_txtName"]);
         m_txtDmg = new F_label(m_achRender["fla_txtDMG"]);
         m_txtTime = new F_label(m_achRender["fla_txtTime"]);
         m_txtBossName = new F_label(m_achRender["fla_txtBossName"]);
         m_mcQuality = m_achRender["fla_mcQuality"];
         m_mcQuality.gotoAndStop(1);
         m_mcState = m_achRender["fla_mcState"];
         m_mcState.gotoAndStop(4);
         m_mcZhanLi = m_achRender["fla_mcZhanLi"];
         m_txtZhanli = new F_label(m_mcZhanLi["fla_txtZhanLi"]);
         m_mcFindState = m_achRender["fla_mcFindState"];
         m_mcFindState.gotoAndStop(1);
         m_soulAvatar = new ResetBitmap();
         m_mcHead = m_achRender["fla_mcAvatarHolder"];
         this.m_mcHead.addChild(this.m_soulAvatar);
         m_soulAvatar.x = 8;
         m_soulAvatar.y = 5;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      public function updateAchInfo(param1:TheRevenantItemData) : void
      {
         m_txtName.text = param1.playerName;
         m_txtDmg.text = param1.dmg;
         var _loc2_:Object = TheRevenantControl.getInstance().getBossDataById(param1.bossId);
         var _loc4_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(int(_loc2_["BossId"]));
         m_txtBossName.text = _loc4_.name;
         m_txtZhanli.text = param1.score;
         if(param1.state == 0)
         {
            m_mcState.gotoAndStop(4);
         }
         else
         {
            m_mcState.gotoAndStop(param1.state);
         }
         m_mcFindState.gotoAndStop(TheRevenantControl.getInstance().m_helpState);
         switch(_loc2_["Quality"])
         {
            case "N":
               m_mcQuality.gotoAndStop(1);
               break;
            case "R":
               m_mcQuality.gotoAndStop(2);
               break;
            case "UR":
               m_mcQuality.gotoAndStop(3);
               break;
            case "SR":
               m_mcQuality.gotoAndStop(4);
               break;
            case "SSR":
               m_mcQuality.gotoAndStop(5);
         }
         m_soulAvatar.getBitmapDataByStr(_loc2_["Image"]);
         var _loc6_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc3_:int = param1.runTime - _loc6_;
         var _loc5_:String = DateManage.getInstance().getTimeEnd(_loc3_);
         if(_loc3_ > 0)
         {
            m_txtTime.text = _loc5_ + "后逃走";
         }
         else
         {
            m_txtTime.text = "";
         }
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_achData = param1 as TheRevenantItemData;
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

