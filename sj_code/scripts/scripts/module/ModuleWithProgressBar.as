package module
{
   import ui.uiLoad.ModuleLoadControl;
   import ui.uiLoad.UILoadControl;
   
   public class ModuleWithProgressBar extends AbsModule
   {
      
      protected var m_barType:int = 1;
      
      public function ModuleWithProgressBar()
      {
         super();
      }
      
      override public function loadSwf(param1:String, param2:Boolean = true) : void
      {
         super.loadSwf(param1,param2);
         if(param2)
         {
            switch(this.m_barType)
            {
               case 1:
                  ModuleLoadControl.getInstance().target = this;
                  break;
               case 2:
                  UILoadControl.getInstance().target = this;
            }
         }
      }
      
      override public function loadBitmap(param1:String, param2:Boolean = true) : void
      {
         super.loadBitmap(param1,param2);
         if(param2)
         {
            switch(this.m_barType)
            {
               case 1:
                  ModuleLoadControl.getInstance().target = this;
                  break;
               case 2:
                  UILoadControl.getInstance().target = this;
            }
         }
      }
      
      override public function onProgress(param1:Number) : void
      {
         super.onProgress(param1);
         switch(this.m_barType)
         {
            case 1:
               ModuleLoadControl.getInstance().onProgress(m_progress,this);
               break;
            case 2:
               UILoadControl.getInstance().onProgress(m_progress,this);
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         switch(this.m_barType)
         {
            case 1:
               ModuleLoadControl.getInstance().onComplete(this);
               break;
            case 2:
               UILoadControl.getInstance().onComplete(this);
         }
      }
   }
}

