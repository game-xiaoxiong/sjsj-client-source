package com.page
{
   public interface IPageManager extends IDisposable
   {
      
      function get currentPage() : int;
      
      function get totalPage() : int;
      
      function set dataProvider(param1:Array) : void;
   }
}

