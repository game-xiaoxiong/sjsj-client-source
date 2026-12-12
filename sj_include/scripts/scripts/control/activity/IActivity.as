package control.activity
{
   import module.IModule;
   
   public interface IActivity extends IModule
   {
      
      function registered() : void;
      
      function set isInGuide(param1:Boolean) : void;
   }
}

