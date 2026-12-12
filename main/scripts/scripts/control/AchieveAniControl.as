package control
{
   import control.load.IProxyMsg;
   import module.AbsModule;
   import ui.PopUpControl;
   import ui.achieve.base.AchieveAni;
   
   public class AchieveAniControl extends AbsModule
   {
      
      private static var m_instance:AchieveAniControl;
      
      private var m_panelAchieve:AchieveAni;
      
      private var m_id:int;
      
      private var m_num:int;
      
      public function AchieveAniControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : AchieveAniControl
      {
         if(!m_instance)
         {
            m_instance = new AchieveAniControl();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         super.init();
         loadSwf("Achieve_Animat_Res");
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         super.resetResource(param1);
         m_panelAchieve = new AchieveAni();
         openPanel();
      }
      
      override public function openPanel() : void
      {
         if(!m_isComplete)
         {
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(!m_panelAchieve.isPopUp)
         {
            m_panelAchieve.openInit(m_id,m_num);
            this.m_panelAchieve.move(320,120);
            this.m_panelAchieve.layer = 9;
            PopUpControl.addPopUp(m_panelAchieve);
         }
      }
      
      public function addId(param1:int) : void
      {
         m_id = param1;
      }
      
      public function addNum(param1:int) : void
      {
         m_num = param1;
      }
      
      override public function closePanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(m_panelAchieve.isPopUp)
         {
            PopUpControl.removePopUp(m_panelAchieve);
         }
      }
      
      override public function openOrClosePanel() : void
      {
         if(!m_isComplete)
         {
            openPanel();
            return;
         }
         if(!m_panelAchieve.isPopUp)
         {
            openPanel();
         }
         else
         {
            closePanel();
         }
      }
   }
}

