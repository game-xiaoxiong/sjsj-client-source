package newFunc.worldTreasure
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class WorldTreasureHelp extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_txtDesc:TextField;
      
      public function WorldTreasureHelp(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("WroldTreasureHelp") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_txtDesc = m_content["fla_txtDesc"];
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function refresh() : void
      {
         m_txtDesc.htmlText = "1、点击探索可进入冒险之地搜寻神兵材料\n\n2、每次探险地点只会开启1个冒险点，请完成当前冒险再去探索新地点，否则再次探索时原来的冒险点有可能会关闭\n\n3、每30分钟将会恢复1次探索次数，探索次数最高可累积到5次\n\n4、本期天地宝鉴地图产出：" + WorldTreasureControl.getInstance().getPassDesc();
      }
   }
}

