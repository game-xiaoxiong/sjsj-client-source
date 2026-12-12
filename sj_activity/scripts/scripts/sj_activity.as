package
{
   import cfg.Global;
   import control.activity.IActivity;
   import event.LocalEvent;
   import module.AbsModule;
   import module.ModuleManager;
   import net.tanabata.TanabataSend;
   import ui.fieldGuide.FieldGuideControl;
   import ui.tanabata.TanabataControl;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class sj_activity extends AbsModule implements IActivity
   {
      
      public function sj_activity()
      {
         super();
         this.init();
      }
      
      override public function init() : void
      {
         super.init();
         ModuleManager.getInstance().pushModule(IActivity,this);
      }
      
      public function set isInGuide(param1:Boolean) : void
      {
         if(param1 == false)
         {
            this.startActivity();
         }
         else
         {
            Global.g_LocalEvents.addEventListener(LocalEvent.NEW_GUIDE_OVER,this.onNewGuideOver);
         }
      }
      
      private function onNewGuideOver(param1:LocalEvent) : void
      {
         this.startActivity();
      }
      
      public function registered() : void
      {
         TanabataControl.getInstance().registered();
         TanabataSend.getBirdList();
         FieldGuideControl.getInstance().registered();
      }
      
      private function startActivity() : void
      {
         TanabataSend.getBridOpenat();
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
      }
      
      override public function openOrClosePanel() : void
      {
         super.openOrClosePanel();
      }
   }
}

