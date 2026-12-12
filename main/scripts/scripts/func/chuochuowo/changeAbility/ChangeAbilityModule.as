package func.chuochuowo.changeAbility
{
   import data.propData.PropBaseData;
   import ui.prompt.PromptControl;
   
   public class ChangeAbilityModule
   {
      
      private static var m_instance:ChangeAbilityModule;
      
      private var _m_panel:ChangeAbilityPanel;
      
      public var m_page:int = 0;
      
      public var item:PropBaseData;
      
      private var m_customFunc:Function;
      
      public function ChangeAbilityModule()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : ChangeAbilityModule
      {
         if(!m_instance)
         {
            m_instance = new ChangeAbilityModule();
         }
         return m_instance;
      }
      
      public function set customFunc(param1:Function) : void
      {
         m_customFunc = param1;
      }
      
      public function get m_panel() : ChangeAbilityPanel
      {
         return _m_panel;
      }
      
      public function set m_panel(param1:ChangeAbilityPanel) : void
      {
         _m_panel = param1;
      }
      
      public function openPanel(param1:int = 3, param2:int = 0, param3:int = 8, param4:Array = null) : void
      {
         if(!m_panel)
         {
            m_panel = new ChangeAbilityPanel();
         }
         m_panel.m_rareNum = param1;
         m_panel.abilityValue = param2;
         m_panel.Range = param3;
         if(param4 == null || param4.length == 0)
         {
            param4 = [];
         }
         m_panel.abilityArr = param4;
         this.m_panel.show();
         this.m_panel.move(232.5,0);
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function changeSuccess() : void
      {
         if(m_panel == null)
         {
            return;
         }
         m_panel.hide();
      }
      
      public function changeFail() : void
      {
      }
      
      public function clickFunc(param1:int, param2:int) : void
      {
         if(m_customFunc != null)
         {
            m_customFunc(param1,param2);
         }
         else
         {
            PromptControl.getInstance().debugText("未定义点击事件");
         }
      }
   }
}

